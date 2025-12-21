import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:android_intent_plus/android_intent.dart';
import 'package:android_intent_plus/flag.dart';

class PermissionHelper {
  /// Request all needed permissions for reminders / full-screen alarms.
  static Future<void> requestAllPermissions(BuildContext context) async {
    if (!Platform.isAndroid) return;

    // 1️⃣  Notification permission (Android 13+)
    if (await Permission.notification.isDenied ||
        await Permission.notification.isPermanentlyDenied) {
      final result = await Permission.notification.request();
      if (!result.isGranted) {
        _showDialog(context, 'Notifications Disabled',
            'Please enable notifications so reminders can appear.');
      }
    }

    // 2️⃣  Exact-alarm permission (Android 12+)
    final plugin = FlutterLocalNotificationsPlugin()
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    try {
      final canSchedule = await plugin?.canScheduleExactNotifications() ?? false;
      if (!canSchedule) {
        await plugin?.requestExactAlarmsPermission();
      }
    } catch (_) {
      // Some devices require manual intent
      const intent = AndroidIntent(
        action: 'android.settings.REQUEST_SCHEDULE_EXACT_ALARM',
        flags: <int>[Flag.FLAG_ACTIVITY_NEW_TASK],
      );
      await intent.launch();
    }

    // 3️⃣  Battery optimization (optional but recommended)
    const batteryIntent = AndroidIntent(
      action: 'android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS',
      data: 'package:com.example.quick_task', // ⚠️ update package id
      flags: <int>[Flag.FLAG_ACTIVITY_NEW_TASK],
    );
    await batteryIntent.launch();
  }

  static void _showDialog(BuildContext context, String title, String message) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    });
  }
}
