import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../firebase_options.dart';
import '../config/app_colors.dart';
import '../config/app_constants.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  debugPrint("Background Notification Received: ${message.messageId}");
}

class NotificationService {
  static Future<void> initialize() async {
    if (kIsWeb) return;

    try {
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

      final FirebaseMessaging messaging = FirebaseMessaging.instance;

      final NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        debugPrint('User granted notification permission');
        await messaging.subscribeToTopic(AppConstants.fcmAllUsersTopic);
        debugPrint('Subscribed to ${AppConstants.fcmAllUsersTopic} topic');
      }

      await messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        final RemoteNotification? notification = message.notification;
        if (notification != null) {
          Get.dialog(
            AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              title: Text(notification.title ?? "🎁 New Offer!"),
              content: Text(notification.body ?? ""),
              actions: [
                TextButton(
                  onPressed: () => Get.back(),
                  child: const Text(
                    "Awesome!",
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
              ],
            ),
          );
        }
      });
    } catch (e) {
      debugPrint("NotificationService init error: $e");
    }
  }
}
