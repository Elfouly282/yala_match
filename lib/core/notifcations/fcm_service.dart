import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class FcmService {
  FcmService({FirebaseMessaging? messaging})
    : _messaging = messaging ?? FirebaseMessaging.instance;

  final FirebaseMessaging _messaging;
  String? _cachedToken;

  Future<String?> initialize() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    debugPrint('🔔 FCM: Permission status: ${settings.authorizationStatus}');

    if (settings.authorizationStatus == AuthorizationStatus.denied) {
      debugPrint('❌ FCM: Notification permission denied by user');
      return null;
    }

    try {
      final token = await _messaging.getToken().timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          debugPrint(
            'FCM getToken timed out (often on iOS Simulator without APNS)',
          );
          return null;
        },
      );
      if (token != null) {
        _cachedToken = token;
        debugPrint('✅ FCM TOKEN: $token');
        return token;
      }
    } catch (e) {
      debugPrint('❌ FCM error: $e');
    }
    return null;
  }

  Future<String?> getToken() async {
    if (_cachedToken != null) {
      debugPrint('📱 FCM: Using cached token');
      return _cachedToken;
    }

    try {
      final token = await _messaging.getToken().timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          debugPrint('FCM getToken timed out');
          return null;
        },
      );
      if (token != null) {
        _cachedToken = token;
        debugPrint('✅ FCM: Got new token: $token');
        return token;
      }
    } catch (e) {
      debugPrint('❌ FCM getToken error: $e');
    }
    return null;
  }
}
