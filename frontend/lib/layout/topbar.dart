import 'dart:async';
import 'dart:html' as html;
import 'package:flutter/material.dart';

class TopBar extends StatefulWidget implements PreferredSizeWidget {
  @override
  final Size preferredSize = const Size.fromHeight(56);

  @override
  State<TopBar> createState() => _TopBarState();
}

class _TopBarState extends State<TopBar> {
  late Timer _timer;
  late DateTime _now;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _now = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF1E1E1E),
      title: Row(
        children: [
          const Text(
            'NADS管理平台',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Center(
              child: Text(
                _now.toString().substring(0, 19),
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
      actions: [
        PopupMenuButton<String>(
          offset: const Offset(0, 50),
          onSelected: (value) {
            if (value == 'logout') {
              html.window.localStorage.clear();
              html.window.location.reload();
            }
            if (value == 'profile') {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('編輯使用者資料（尚未實作）')),
              );
            }
            if (value == 'password') {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );

            }
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'profile', child: Text('編輯個人資料')),
            PopupMenuItem(value: 'password', child: Text('變更密碼')),
            PopupMenuDivider(),
            PopupMenuItem(value: 'logout', child: Text('登出')),
          ],
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CircleAvatar(
              backgroundColor: Colors.blueGrey,
              child: const Icon(Icons.person),
            ),
          ),
        ),
      ],
    );
  }
}
