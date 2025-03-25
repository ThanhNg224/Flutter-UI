import 'package:flutter/material.dart';

import '../entity/product.dart';
import 'login_page.dart';
import 'register_page.dart';
import 'package:http/http.dart' as http;
import 'dart:async';
import 'dart:convert';


class LoginOrRegisterPage extends StatefulWidget {
  final VoidCallback onLoginSuccess;

  const LoginOrRegisterPage({super.key, required this.onLoginSuccess});

  @override
  State<LoginOrRegisterPage> createState() => _LoginOrRegisterPageState();
}

class _LoginOrRegisterPageState extends State<LoginOrRegisterPage> {
  bool showLoginPage = true;

  //toggle between login and register page
  void togglePage() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLoginPage) {
      return LoginPage(
        onTap: togglePage,
        onLoginSuccess: widget.onLoginSuccess,
      );
    } else {
      return RegisterPage(
        onTap: togglePage,
        onLoginSuccess: widget.onLoginSuccess,
      );
    }
  }
}

//http package 
List<Product> parseBody(String respondBody) {
  final parsed = json.decode(respondBody).cast<Map<String, dynamic>>();
  return parsed.map<Product>((json) => Product.fromMap(json)).toList();
}

Future<List<Product>> fetchProducts(String url) async {
  final response = await http.get(Uri.parse('http://192.168.1.210:8000/product'));
  if (response.statusCode == 200) {
    return parseBody(response.body);
  } else {
    throw Exception('Failed to fetch products');
  }
}