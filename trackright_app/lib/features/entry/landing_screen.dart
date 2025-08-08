import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('TrackRight')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('A friendly platform for informal businesses',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(color: cs.primary, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            FilledButton(onPressed: () => context.go('/about'), child: const Text('About')),
            const SizedBox(height: 12),
            FilledButton.tonal(onPressed: () => context.go('/join'), child: const Text('Join the Pilot')),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: () => context.go('/role'), child: const Text('Choose Your Role')),
          ],
        ),
      ),
    );
  }
}
