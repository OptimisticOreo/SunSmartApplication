
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'home_screen.dart';
import 'login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isLoggedIn = false;
  String _loginError = '';

  void _login(String email, String password) {
    if (email == 'admin' && password == 'admin') {
      setState(() {
        _isLoggedIn = true;
        _loginError = '';
      });
    } else {
      setState(() {
        _loginError = 'Invalid email or password';
      });
    }
  }

  void _logout() {
    setState(() {
      _isLoggedIn = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sun Smart',
      home: _isLoggedIn
          ? HomeScreen(onLogout: _logout)
          : LoginScreen(onLogin: _login, loginError: _loginError),
    );
  }
}
