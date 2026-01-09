import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../pages/user_manage_page.dart';
import '../pages/audit_log_page.dart';

class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    final isAdmin = AuthService.role() == "admin";

    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            child: Text(
              "NADS25",
              style: TextStyle(fontSize: 20),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Home"),
            onTap: () => Navigator.pop(context),
          ),

          if (isAdmin) ...[
            const Divider(),

            ListTile(
              leading: const Icon(Icons.people),
              title: const Text("User Management"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const UserManagePage(),
                  ),
                );
              },
            ),

            ListTile(
              leading: const Icon(Icons.history),
              title: const Text("Audit Logs"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AuditLogPage(),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
