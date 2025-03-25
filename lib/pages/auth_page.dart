import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:push_notification/pages/login_or_register_page.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:push_notification/pages/noti_page.dart';

import 'product_list_scoped.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});
  static RemoteMessage? pendingMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if(snapshot.hasData) {
            if(pendingMessage != null) {
              final message = pendingMessage!;
              pendingMessage = null;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => NotiPage(message: message)),
                );
              });
            }
            return MyHomePageScp();
          } else {
            return LoginOrRegisterPage(
              onLoginSuccess: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const AuthPage())  
                );
              },
            );
          }
        }
      ),
    );
  }
}