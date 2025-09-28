import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class FirebaseService {
  static Future<void> initialize() async {
    try {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: 'YOUR_API_KEY',
          appId: 'YOUR_APP_ID',
          messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
          projectId: 'YOUR_PROJECT_ID',
          storageBucket: 'YOUR_STORAGE_BUCKET',
        ),
      );

      // Configure FCM
      await _configureFCM();
    } catch (e) {
      debugPrint('Failed to initialize Firebase: $e');
    }
  }

  static Future<void> _configureFCM() async {
    final messaging = FirebaseMessaging.instance;

    // Request permission for notifications
    final settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      // Get FCM token
      final token = await messaging.getToken();
      debugPrint('FCM Token: $token');

      // Handle token refresh
      messaging.onTokenRefresh.listen((token) {
        debugPrint('FCM Token Refreshed: $token');
        // TODO: Send token to backend
      });

      // Handle incoming messages when app is in foreground
      FirebaseMessaging.onMessage.listen((message) {
        debugPrint('Received foreground message: ${message.notification?.title}');
        // TODO: Show local notification
      });

      // Handle message open when app is in background/terminated
      FirebaseMessaging.onMessageOpenedApp.listen((message) {
        debugPrint('Message opened: ${message.notification?.title}');
        // TODO: Handle navigation based on message data
      });
    }
  }
}