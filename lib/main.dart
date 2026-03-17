import 'dart:async';
import 'package:Lumio/serviceLocator.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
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
    final remaining = const Duration(milliseconds: 2500) - elapsed;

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
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeIn;
  late final Animation<double> _fadeOut;

  @override
  void initState() {
    super.initState();

    // Total: 600ms fade in + 1200ms hold + 400ms fade out = 2200ms
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    // Fade in: 0 → 600ms  (0.0 → 0.273 of total)
    _fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.273, curve: Curves.easeIn),
      ),
    );

    // Fade out: 1800ms → 2200ms  (0.818 → 1.0 of total)
    _fadeOut = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.818, 1.0, curve: Curves.easeOut),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            // During 0–600ms use fadeIn, during 600–1800ms stay at 1.0,
            // during 1800–2200ms use fadeOut
            final opacity = _fadeIn.value * _fadeOut.value;
            return Opacity(
              opacity: opacity.clamp(0.0, 1.0),
              child: child,
            );
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Logo
              Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  border: Border.all(color: AppColors.border, width: 2),
                  boxShadow: AppShadows.card,
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  'assets/images/new_logo.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 24),
              // App name
              Text(
                'Lumio',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
