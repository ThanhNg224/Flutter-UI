import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:push_notification/main.dart';
import 'package:push_notification/pages/auth_page.dart';
import 'package:push_notification/pages/noti_page.dart';


Future<void> handleBackgroundMessage(RemoteMessage message) async {
  print('Title: ${message.notification?.title}');
  print('Body: ${message.notification?.body}');
  print('Payload: ${message.data}');
}

class FirebaseApi {
  final _firebaseMessaging = FirebaseMessaging.instance;

  final _androidChannel = const AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'This is an important notification.',
    importance: Importance.defaultImportance,
  );
  final _localNotifications = FlutterLocalNotificationsPlugin();

  void handleMessage(RemoteMessage? message) async {
    if (message == null) return;

    //check login state
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser != null) {
      // Kiểm tra nếu NotiPage đã mở
      final currentRoute = navigatorKey.currentState?.context.widget.toStringShort();
      if (currentRoute != "NotiPage") {
        // Điều hướng tới NotiPage nếu chưa mở
        navigatorKey.currentState?.pushReplacementNamed(
          NotiPage.route,
          arguments: message,
        );
      }
    } else {
      AuthPage.pendingMessage = message;
      
      navigatorKey.currentState?.pushAndRemoveUntil(
        MaterialPageRoute(
          // builder: (context) => LoginOrRegisterPage(
          //   onLoginSuccess: () {
          //     Navigator.pushReplacement(
          //       context,
          //       MaterialPageRoute(builder: (context) =>  MyHomePageScp()),
          //     );
          //   }
          // ),
          builder: (context) => const AuthPage()
        ),
        (route) => false, // Xóa tất cả các trang trước đó
      );
    }
  }

  Future initLocalNotifications() async {
    const iOS = DarwinInitializationSettings();
    const android = AndroidInitializationSettings('@drawable/favicon');
    const settings = InitializationSettings(android: android, iOS: iOS);

    await _localNotifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (notificationResponse) {
        if (notificationResponse.payload != null) {
          final message = RemoteMessage.fromMap(jsonDecode(notificationResponse.payload!));
          handleMessage(message);
        }
      }
    );

    final platform = _localNotifications
            .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await platform?.createNotificationChannel(_androidChannel);
  }

  Future initPushNotification() async {
    await FirebaseMessaging.instance
      .setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
    );

    //Receive notification when app is killed or in the background
    FirebaseMessaging.instance.getInitialMessage().then(handleMessage);

    //Handle notification when user taps on
    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);

    //Handle notification when app is in the background but user taps on it.
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);

    //Handle notification in foreground
    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;
      if (notification == null) return;

      _localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            _androidChannel.id,
            _androidChannel.name,
            channelDescription: _androidChannel.description,
            icon: '@drawable/favicon'
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        payload: jsonEncode(message.toMap()),
      );
    });
  }

  Future<void> initNotifications() async {
    await _firebaseMessaging.requestPermission();
    final fCMToken = await _firebaseMessaging.getToken();
    print('Token: $fCMToken');
    initPushNotification();
    initLocalNotifications();
  }
}