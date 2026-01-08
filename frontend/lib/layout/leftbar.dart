import 'package:flutter/material.dart';

class LeftBar extends StatelessWidget {
  const LeftBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: const Color(0xFF2A2A2A),
      child: ListView(
        children: const [
          SizedBox(height: 16),
          ListTile(
            leading: Icon(Icons.people, color: Colors.white70),
            title: Text('User Management', style: TextStyle(color: Colors.white)),
          ),
          ListTile(
            leading: Icon(Icons.extension, color: Colors.white70),
            title: Text('Future App', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
