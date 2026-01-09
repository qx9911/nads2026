import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../widgets/auth_scaffold.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final usernameCtrl = TextEditingController();
  String message = "";
  bool loading = false;

  Future<void> submit() async {
    setState(() {
      loading = true;
      message = "";
    });

    final res = await http.post(
      Uri.parse("http://localhost:20010/api/auth/forgot-password"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": usernameCtrl.text,
      }),
    );

    setState(() {
      loading = false;
      message = res.statusCode == 200
          ? "如果帳號存在，重設密碼信已寄出"
          : "發送失敗";
    });
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: "Forgot Password",
      child: Column(
        children: [
          TextField(
            controller: usernameCtrl,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              labelText: "Username",
              filled: true,
              fillColor: Color(0xFF020617),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: loading ? null : submit,
              child: const Text("Send Reset Email"),
            ),
          ),
          if (message.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                message,
                style: const TextStyle(color: Colors.greenAccent),
              ),
            ),
        ],
      ),
    );
  }
}
