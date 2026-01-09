import 'package:flutter/material.dart';

import 'services/auth_service.dart';
import 'pages/login_page.dart';
import 'pages/reset_password.dart';
import 'pages/admin_home.dart';
import 'pages/user_home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();

    // token 即將過期 → 強制登出（目前策略）
    if (AuthService.isLoggedIn() &&
        AuthService.willExpireSoon(seconds: 60)) {
      AuthService.logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NADS25',
      theme: ThemeData.dark(),
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    if (!AuthService.isLoggedIn()) {
      return LoginPage();
    }

    if (AuthService.role() == "admin") {
      return AdminHome();
    }

    return UserHome();
  }
}
