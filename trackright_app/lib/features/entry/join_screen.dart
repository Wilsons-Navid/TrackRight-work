import 'package:flutter/material.dart';

class JoinScreen extends StatelessWidget {
  const JoinScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Join the Pilot')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text('Fill a short form (coming soon) to join the pilot.'),
        ],
      ),
    );
  }
}
