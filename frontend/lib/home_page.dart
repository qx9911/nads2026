import 'package:flutter/material.dart';
import 'pages/user_manage_page.dart';
import 'utils/token_store.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> logout(BuildContext context) async {
    await TokenStore.clear();
    Navigator.pushReplacementNamed(context, '/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NADS25 Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context),
          )
        ],
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text('User Management'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => UserManagePage()),
            );
          },
        ),
      ),
    );
  }
}
