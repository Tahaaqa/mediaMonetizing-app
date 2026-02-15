import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';

import '../../serviceLocator.dart';
import '../network/DioSetup.dart';

class FCMHandler {
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  static StreamSubscription<String>? _tokenRefreshSubscription;
  static bool _initialized = false;
  static String? _currentToken;

  // Get Dio instance from GetIt
  static DioClient get _dio => getIt<DioClient>();

  static Future<void> initialize() async {
    if (_initialized) return;

    try {
      await _setupFCM();
      _initialized = true;
    } catch (e) {
      print('FCM initialization error: $e');
    }
  }

  static Future<void> _setupFCM() async {
    final settings = await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted notification permission');
      await _handleToken();
      _setupMessageHandling();
    } else {
      print('User declined or has not granted permission');
    }
  }

  static Future<void> _handleToken() async {
    try {
      // Get token and send to server
      _currentToken = await _fcm.getToken();
      print(_currentToken);
      if (_currentToken != null) await _sendTokenToServer(_currentToken!);

      // Setup token refresh listener
      _tokenRefreshSubscription = _fcm.onTokenRefresh.listen((newToken) {
        _currentToken = newToken;
        _sendTokenToServer(newToken);
      });

      await _fcm.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );
    } catch (e) {
      print('Token handling error: $e');
    }
  }

  static Future<void> _sendTokenToServer(String token) async {
    try {
      await _dio.dio.post('/fcm/registration', data: {'token': token});
      print('Token successfully sent to server');
    } catch (e) {
      print('Failed to send token: $e');
    }
  }

  static Future<void> dispose() async {
    try {
      // Cancel the token refresh listener
      await _tokenRefreshSubscription?.cancel();
      _tokenRefreshSubscription = null;

      // Remove the token from server if it exists
      if (_currentToken != null) {
        await _removeTokenFromServer(_currentToken!);
      }

      // Delete the local token
      await _fcm.deleteToken();

      _currentToken = null;
      _initialized = false;
    } catch (e) {
      print('Error disposing FCMHandler: $e');
    }
  }

  static Future<void> _removeTokenFromServer(String token) async {
    try {
      await _dio.dio.delete('/fcm/remove');
      print('Token successfully removed from server');
    } catch (e) {
      print('Failed to remove token: $e');
    }
  }

  static void _setupMessageHandling() {
    // Handle messages in different states
    FirebaseMessaging.onMessage.listen(_handleMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
    FirebaseMessaging.instance.getInitialMessage().then(_handleMessage);
  }

  static void _handleMessage(RemoteMessage? message) {
    if (message == null) return;

    // Handle notification data (compliant with Google Play policies)
    final notification = message.notification;
    final data = message.data;

    if (notification != null) {
      // Display notification or update UI
    }
  }
}
