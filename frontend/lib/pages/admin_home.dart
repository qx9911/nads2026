import 'package:flutter/material.dart';
import '../layout/main_layout.dart';

class AdminHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: const Center(child: Text('Admin Home Page')),
    );
  }
}
