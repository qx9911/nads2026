import 'package:flutter/material.dart';
import 'topbar.dart';
import 'leftbar.dart';
import 'footbar.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: TopBar(),
      body: Row(
        children: [
          const LeftBar(),
          Expanded(
            child: Container(
              color: const Color(0xFF121212),
              child: child,
            ),
          ),
        ],
      ),
      bottomNavigationBar: const FootBar(),
    );
  }
}
