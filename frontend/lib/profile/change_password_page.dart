import 'dart:convert';
import 'dart:html' as html;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage();

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final oldCtrl = TextEditingController();
  final newCtrl = TextEditingController();

  Future<void> _submit() async {
    final token = html.window.localStorage['token'];

    await http.post(
      Uri.parse('/api/user/change-password'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'old_password': oldCtrl.text,
        'new_password': newCtrl.text,
      }),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('密碼已更新')),
    );

    oldCtrl.clear();
    newCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 420,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('變更密碼', style: TextStyle(fontSize: 20)),
                TextField(controller: oldCtrl, obscureText: true, decoration: const InputDecoration(labelText: '舊密碼')),
                TextField(controller: newCtrl, obscureText: true, decoration: const InputDecoration(labelText: '新密碼')),
                const SizedBox(height: 20),
                ElevatedButton(onPressed: _submit, child: const Text('更新密碼')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
