import 'dart:async';
import 'package:Lumio/serviceLocator.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gif/gif.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'AppStartCubit/cubit/appStartCubit.dart';
import 'AppStartCubit/state/appStartStates.dart';
import 'Features/accountSetup/presentation/screen/SetupScreen.dart';
import 'Features/createLink/domain/entity/MediaCreatedEntity.dart';
import 'Features/createLink/presentation/widgets/SuccessCreationScreen.dart';
import 'Features/homeScreen/presentation/screen/Home.dart';
import 'Features/register&login/presentation/bloc/state/states.dart'
    hide AuthInitial;
import 'Features/register&login/presentation/screens/login&register.dart';
import 'core/FCM/NotificationService.dart';
import 'core/FCM/NotificationsInit.dart';
import 'core/SharedPref/SharedPrefService.dart';
import 'core/network/DioSetup.dart';
import 'core/utils/colors/appColors.dart';
import 'core/utils/routes/routes.dart';
import 'core/utils/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //SharedPreferences.setMockInitialValues({});
  // Initialize all critical services first
  await _initializeAppServices();

  runApp(const MyApp());
}

Future<void> _initializeAppServices() async {
  //SharedPreferences.setMockInitialValues({});

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  await SetupServiceLocator();
  await Firebase.initializeApp();
  await NotificationService.initialize();

  _setupFcmTokenRefresh();
}

void _setupFcmTokenRefresh() {
  FirebaseMessaging.instance.onTokenRefresh.listen((fcmToken) async {
    if (getIt<SharedPrefrenceServices>().getAccessToken() != null) {
      try {
        await getIt<DioClient>().dio.post(
          '/fcm/registration',
          data: {'token': fcmToken},
        );
      } catch (e) {
        debugPrint('Failed to send refreshed token: $e');
      }
    }
  });

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint("Handling background message: ${message.messageId}");
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lumio',
      theme: AppTheme.lightTheme,
      routes: getIt<Routing>().AllRoutes,
      home: BlocProvider(
        create: (context) => getIt<AuthCubit>()..checkUserAuthentication(),
        child: const _AppInitializer(),
      ),
    );
  }
}

class _AppInitializer extends StatefulWidget {
  const _AppInitializer();

  @override
  State<_AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<_AppInitializer> {
  bool _minimumSplashTimeElapsed = false;
  bool _initialChecksComplete = false;
  late DateTime _startTime;

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Calculate remaining time to ensure minimum 4 seconds
    final elapsed = DateTime.now().difference(_startTime);
    final remaining = Duration(seconds: 4) - elapsed;

    if (remaining > Duration.zero) {
      await Future.delayed(remaining);
    }

    setState(() {
      _minimumSplashTimeElapsed = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthorizedWithSetupComplete ||
            state is AuthorizedWithSetupNotComplete) {
          unawaited(FCMHandler.initialize());
        }
      },
      builder: (context, state) {
        // Show splash screen until we have both:
        // 1. Minimum 4 seconds elapsed AND
        // 2. Authentication state is determined
        final shouldShowSplash =
            !_minimumSplashTimeElapsed ||
            state is AuthInitial ||
            state is AuthLoading;

        if (shouldShowSplash) {
          return const SplashScreen();
        }

        // Once minimum time has passed and we have a valid state
        if (state is NotAuthenticated) return loginregister();
        if (state is AuthorizedWithSetupNotComplete) return SetupScreen();
        if (state is AuthorizedWithSetupComplete) return const homePage();

        // Fallback - should theoretically never reach here
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final GifController _gifController;
  bool _gifCompleted = false;

  @override
  void initState() {
    super.initState();
    _gifController = GifController(vsync: this);
  }

  @override
  void dispose() {
    _gifController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Gif(
          controller: _gifController,
          image: const AssetImage(
            'assets/SplashScreenAnimation/SplashGifNoBG.gif',
          ),
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height - 600,
          fit: BoxFit.cover,
          placeholder:
              (context) => const SizedBox(), // Show nothing while loading
          fps: 60, // Adjust frame rate as needed
          autostart: Autostart.once, // We'll control playback manually
        ),
      ),
    );
  }
}
