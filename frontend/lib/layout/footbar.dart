import 'package:flutter/material.dart';

class FootBar extends StatelessWidget {
  const FootBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32,
      color: const Color(0xFF1E1E1E),
      alignment: Alignment.center,
      child: const Text(
        'NADS25 © System Announcement Area',
        style: TextStyle(fontSize: 12, color: Colors.white54),
      ),
    );
  }
}
