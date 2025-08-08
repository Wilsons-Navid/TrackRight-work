import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          ListTile(title: Text('Name'), subtitle: Text('Guest')),
          ListTile(title: Text('Email'), subtitle: Text('guest@example.com')),
        ],
      ),
    );
  }
}
