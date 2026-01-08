import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../utils/token_store.dart';

class UserManagePage extends StatefulWidget {
  @override
  State<UserManagePage> createState() => _UserManagePageState();
}

class _UserManagePageState extends State<UserManagePage> {
  List users = [];
  bool loading = true;

  Future<void> loadUsers() async {
    final token = await TokenStore.load();
    final res = await http.get(
      Uri.parse('http://localhost:20010/api/users'),
      headers: {'Authorization': 'Bearer $token'},
    );

    users = jsonDecode(res.body);
    setState(() => loading = false);
  }

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('User Management')),
      body: ListView(
        children: users.map((u) {
          return ListTile(
            title: Text(u['username']),
            subtitle: Text('role: ${u['role']}'),
          );
        }).toList(),
      ),
    );
  }
}
