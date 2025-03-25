import 'package:push_notification/components/my_button.dart';
import 'package:push_notification/components/square_tile.dart';
import 'package:push_notification/components/textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  final Function()? onTap;
  final VoidCallback onLoginSuccess;

  const RegisterPage({super.key, required this.onTap, required this.onLoginSuccess});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  // final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void dispose() {
    // Giải phóng controller
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void signUserUp() async {
    // show loading circle
    _showLoadingDialog();

    // try to login
    try {
      if (_confirmPasswordController.text.trim() == _passwordController.text.trim()) {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _usernameController.text,
          password: _passwordController.text,
        );
        // pop the loading circle
        _dismissDialog();
      } else {
        _dismissDialog();
        _showErrorDialog('Passwords do not match');
      }

    } on FirebaseAuthException catch (ex) {
      // pop the loading circle
      _dismissDialog();

      final errorMessage = _getErrorMessage(ex.code);
      if (errorMessage != null) {
        _showErrorDialog(errorMessage);
      }  
    }
  }

  void _showLoadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: true, // Ngăn người dùng tắt loading dialog
      builder: (context) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }

  void _dismissDialog() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Error"),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  String? _getErrorMessage(String errorCode) {
    // Ánh xạ mã lỗi tới thông báo tương ứng
    const errorMessages = {
      'invalid-credential': "Incorrect Username/Password",
      'channel-error': "Username and password are required",
      'user-not-found': "No account found for this email",
      'invalid-email': "Invalid email",
      'wrong-password': "Incorrect password",
      'password-match-error': 'Password don\'t match',
      'weak-password': "Password should be at least 6 characters"
    };
    return errorMessages[errorCode] ?? "An unknown error occurred";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   flexibleSpace: const Image(
      //     image: AssetImage('assets/logos/3.png'),
      //     fit: BoxFit.contain,// Để hình ảnh bao phủ toàn bộ không gian
      //   ),
      // ),
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: <Widget>[
                const SizedBox(height: 30),

                const Icon(
                  Icons.lock,
                  size: 50,
                ),

                const SizedBox(height: 50),
                Text(
                  'Create a new account',
                  style: TextStyle(color: Colors.grey[850], fontSize: 16),
                ),
                const SizedBox(height: 25),
                MyTextField(
                  controller: _usernameController,
                  hintText: 'Email',
                  obscureText: false,
                ),
                const SizedBox(
                  height: 10,
                ),
                MyTextField(
                  controller: _passwordController,
                  hintText: 'Password',
                  obscureText: true,
                ),
                const SizedBox(
                  height: 10,
                ),
                MyTextField(
                  controller: _confirmPasswordController, 
                  hintText: 'Confirm Password',
                  obscureText: true,
                ),
                const SizedBox(
                  height: 10,
                ),
                //Forgot Password
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Forgot Password?',
                        style: TextStyle(color: Colors.grey[500]),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                MyButton(
                  onTap: signUserUp,
                  text: "Sign up",
                ),
                const SizedBox(height: 25),
                //Or continue with
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    children: [
                      Expanded(
                          child: Divider(
                        thickness: 0.5,
                        color: Colors.grey[400],
                      )),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Text(
                          'Or continue with',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ),
                      Expanded(
                          child: Divider(
                        thickness: 0.5,
                        color: Colors.grey[400],
                      ))
                    ],
                  ),
                ),
                const SizedBox(height: 50),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SquareTile(imagePath: 'assets/logos/google.png'),
                    SizedBox(width: 25),
                    SquareTile(imagePath: 'assets/logos/apple.png')
                  ],
                ),
                const SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account?',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: widget.onTap,
                      child: const Text(
                        'Login now',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        )
      ),
    );
  }
}