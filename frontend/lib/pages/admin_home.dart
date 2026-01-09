import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/side_bar.dart';

class AdminHome extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideBar(),
      appBar: AppBar(
        title: const Text("Admin Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => AuthService.logout(),
          )
        ],
      ),
      body: const Center(
        child: Text("Welcome, Admin"),
      ),
    );
  }
}
