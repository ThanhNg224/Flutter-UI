import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import 'product_list_scoped.dart';

class NotiPage extends StatelessWidget {
  static const route = '/noti_page';
  final RemoteMessage? message;

  const NotiPage({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    // final RemoteMessage? message = ModalRoute.of(context)?.settings.arguments as RemoteMessage?;
    final args = ModalRoute.of(context)?.settings.arguments as RemoteMessage?;
    final notification = message ?? args;

    if (notification is! RemoteMessage) {
      return Scaffold(
        appBar: AppBar(title: const Text('Push Notification')),
        body: const Center(child: Text('Invalid message data')),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Push Notification'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Quay lại MyHomePageScp khi nhấn nút back
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => MyHomePageScp()),
              (route) => false,
            );
          },
        ),
      ),
      body:  Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Text('${notification.notification?.title}'),
            // Text('${notification.notification?.body}'),
            // Text('${notification.data}'),
            Text(
              notification != null
                  ? 'Notification Data:\nTitle: ${notification.notification?.title}\nBody: ${notification.notification?.body}\nData: ${notification.data}'
                  : 'No Notification Data',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}