import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChooseRoleScreen extends StatelessWidget {
  const ChooseRoleScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Your Role')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _RoleTile(icon: Icons.store, label: 'Businesses', onTap: () => context.go('/dashboard')),
            const SizedBox(height: 12),
            _RoleTile(icon: Icons.local_shipping, label: 'Drivers', onTap: () => context.go('/driver/update')),
            const SizedBox(height: 12),
            _RoleTile(icon: Icons.people, label: 'Customers', onTap: () => context.go('/customer/watch')),
          ],
        ),
      ),
    );
  }
}

class _RoleTile extends StatelessWidget {
  const _RoleTile({required this.icon, required this.label, this.onTap});
  final IconData icon; final String label; final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      tileColor: Theme.of(context).colorScheme.surface,
      leading: Icon(icon),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
