import 'dart:convert';
import 'dart:html' as html;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'admin_home.dart';

class LoginPage extends StatelessWidget {
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  Future<void> login(BuildContext context) async {
    final res = await http.post(
      Uri.parse('http://192.168.16.240:20010/api/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': _userCtrl.text,
        'password': _passCtrl.text,
      }),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      html.window.localStorage['access_token'] = data['access_token'];
      html.window.localStorage['role'] = data['user']['role'];

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => AdminHomePage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 320,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('NADS25 Login', style: TextStyle(fontSize: 22)),
              TextField(controller: _userCtrl, decoration: const InputDecoration(labelText: 'Username')),
              TextField(controller: _passCtrl, obscureText: true, decoration: const InputDecoration(labelText: 'Password')),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => login(context),
                child: const Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
