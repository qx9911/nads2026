import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class TopBar extends StatelessWidget implements PreferredSizeWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AuthService.getUser();
    final username = user?["username"] ?? "";

    return AppBar(
      title: const Text("NADS25"),
      actions: [
        if (username.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Center(
              child: Text(
                username,
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),
        IconButton(
          icon: const Icon(Icons.logout),
          onPressed: () => AuthService.logout(),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
