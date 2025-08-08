import 'package:flutter/material.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/gap.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Today's Reports", style: Theme.of(context).textTheme.titleMedium),
                      const Gap(8),
                      Text('12', style: Theme.of(context).textTheme.displaySmall?.copyWith(color: cs.primary, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              const Gap(16),
              Expanded(
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Open Cases', style: Theme.of(context).textTheme.titleMedium),
                      const Gap(8),
                      Text('5', style: Theme.of(context).textTheme.displaySmall?.copyWith(color: cs.secondary, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const Gap(16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Quick Actions', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                const Gap(12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _ActionChip(icon: Icons.add, label: 'New Report', onTap: () => Navigator.of(context).pushNamed('/reports/new')),
                    _ActionChip(icon: Icons.map, label: 'View Map', onTap: () => Navigator.of(context).pushNamed('/map')),
                    _ActionChip(icon: Icons.assignment, label: 'All Reports', onTap: () => Navigator.of(context).pushNamed('/reports')),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  const _ActionChip({required this.icon, required this.label, this.onTap});
  final IconData icon; final String label; final VoidCallback? onTap;
  @override Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Theme.of(context).colorScheme.surface,
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon), const Gap(8), Text(label)])
      ),
    );
  }
}
