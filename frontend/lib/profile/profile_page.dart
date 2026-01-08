import 'dart:convert';
import 'dart:html' as html;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProfilePage extends StatefulWidget {
  const ProfilePage();

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final token = html.window.localStorage['token'];
    final res = await http.get(
      Uri.parse('/api/user/me'),
      headers: {'Authorization': 'Bearer $token'},
    );

    final data = jsonDecode(res.body);
    _nameCtrl.text = data['display_name'] ?? '';
    _emailCtrl.text = data['email'] ?? '';
  }

  Future<void> _save() async {
    final token = html.window.localStorage['token'];

    await http.put(
      Uri.parse('/api/user/me'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'display_name': _nameCtrl.text,
        'email': _emailCtrl.text,
      }),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('個人資料已更新')),
    );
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
                const Text('個人資料', style: TextStyle(fontSize: 20)),
                TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: '顯示名稱')),
                TextField(controller: _emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
                const SizedBox(height: 20),
                ElevatedButton(onPressed: _save, child: const Text('儲存')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
