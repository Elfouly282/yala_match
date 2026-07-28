// import 'dart:developer';
//
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
//
// import '../../firebase_options.dart';
//
// class NotificationHelper {
//   static Future<void> initialize(FlutterLocalNotificationsPlugin fln) async {
//     const AndroidInitializationSettings androidInit =
//         AndroidInitializationSettings('@mipmap/launcher_icon');
//     const DarwinInitializationSettings iosInit = DarwinInitializationSettings();
//
//     final InitializationSettings settings = InitializationSettings(
//       android: androidInit,
//       iOS: iosInit,
//     );
//
//     await fln.initialize(settings);
//
//     const AndroidNotificationChannel channel = AndroidNotificationChannel(
//       'default_channel',
//       'Default',
//       description: 'Default notifications',
//       importance: Importance.max,
//     );
//
//     final androidPlugin = fln
//         .resolvePlatformSpecificImplementation<
//           AndroidFlutterLocalNotificationsPlugin
//         >();
//
//     await androidPlugin?.createNotificationChannel(channel);
//     await androidPlugin?.requestNotificationsPermission();
//
//     await FirebaseMessaging.instance
//         .setForegroundNotificationPresentationOptions(
//           alert: true,
//           badge: true,
//           sound: true,
//         );
//
//     FirebaseMessaging.onMessage.listen((message) async {
//       await showNotification(message, fln);
//     });
//
//     FirebaseMessaging.onMessageOpenedApp.listen((message) {
//       log('Notification clicked: ${message.data}');
//     });
//
//     final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
//     if (initialMessage != null) {
//       log('Opened from terminated notification');
//     }
//   }
//
//   static Future<void> showNotification(
//     RemoteMessage message,
//     FlutterLocalNotificationsPlugin fln,
//   ) async {
//     final title = message.notification?.title ?? message.data['title'];
//     final body = message.notification?.body ?? message.data['body'];
//
//     if (title == null && body == null) return;
//
//     const AndroidNotificationDetails androidDetails =
//         AndroidNotificationDetails(
//           'default_channel',
//           'Default',
//           channelDescription: 'Default notifications',
//           importance: Importance.max,
//           priority: Priority.max,
//           playSound: true,
//           icon: '@mipmap/launcher_icon',
//           largeIcon: DrawableResourceAndroidBitmap('@mipmap/launcher_icon'),
//         );
//
//     const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
//       presentAlert: true,
//       presentBadge: true,
//       presentSound: true,
//     );
//
//     const NotificationDetails details = NotificationDetails(
//       android: androidDetails,
//       iOS: iosDetails,
//     );
//
//     await fln.show(
//       message.hashCode,
//       title?.toString(),
//       body?.toString(),
//       details,
//     );
//   }
// }
//
// @pragma('vm:entry-point')
// Future<void> myBackgroundMessageHandler(RemoteMessage message) async {
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//   if (kDebugMode) {
//     log('🔔 Background message: ${message.messageId} ${message.data}');
//   }
// }
