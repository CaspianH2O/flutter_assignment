import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatelessWidget {
  final AuthService _authService;

  LoginScreen({Key? key, required AuthService authService})
      : _authService = authService,
        super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton.icon(
          icon: Icon(Icons.login),
          label: Text('Sign in with Google'),
          onPressed: () async {
            User? user = await _authService.signInWithGoogle();
            print('Login result: $user');
          },
        ),
      ),
    );
  }
}
