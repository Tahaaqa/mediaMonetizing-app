import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class NotificationService {
  static final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  static Future<void> initialize() async {
    // Request permissions
    await _requestPermissions();



    // Set up message handlers
    _setupMessageHandlers();
  }

  static Future<void> _requestPermissions() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    print('Notification permission status: ${settings.authorizationStatus}');
  }



  static void _setupMessageHandlers() {
    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Foreground message received: ${message.messageId}');
      _handleMessage(message, context: null);
    });

    // When app is opened from terminated state
    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
      if (message != null) {
        print('App opened from terminated state with message: ${message.messageId}');
        _handleMessage(message, context: null);
      }
    });

    // When app is in background but opened from notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('App opened from background with message: ${message.messageId}');
      _handleMessage(message, context: null);
    });
  }

  static void _handleMessage(RemoteMessage message, {BuildContext? context}) {
    print('Message data: ${message.data}');

    if (message.notification != null) {
      print('Notification Title: ${message.notification?.title}');
      print('Notification Body: ${message.notification?.body}');
    }

    // You can add navigation logic here if you have context
    // Example:
    // if (context != null && message.data['route'] == 'home') {
    //   Navigator.pushNamed(context, '/home');
    // }
  }
}