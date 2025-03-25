import 'package:flutter/services.dart';

class NotiOnKill {
  static const platform = MethodChannel(
      'com.example.flutter_notif_on_kill_poc/flutter_notif_on_kill_poc');

  static Future<void> toggleNotiOnKill(bool value) async {
    try {
      if (value) {
        await platform.invokeMethod(
          'setNotificationOnKillService', 
          {
            'title': "Application killed!",
            'description': "The application just got killed."
          }
        );
        print('NotificatioOnKillService set successfully');
      } else {
        await platform.invokeMethod('stopNotificationOnKillService');
        print('NotificatioOnKillService unset successfully');
      }
    } catch (e) {
      print('NotificationOnKillService error: $e');
    }
  }
}