import 'package:flutter/material.dart';

class AdminResolveScreen extends StatefulWidget {
  const AdminResolveScreen({super.key});
  @override State<AdminResolveScreen> createState() => _AdminResolveScreenState();
}

class _AdminResolveScreenState extends State<AdminResolveScreen> {
  final _items = List.generate(6, (i) => {'id': i + 1, 'title': 'Report ${i + 1}', 'status': 'Open'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin – Resolve')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemBuilder: (_, i) {
          final it = _items[i];
          return ListTile(
            title: Text(it['title'] as String),
            subtitle: Text('Status: ${it['status']}'),
            trailing: FilledButton(
              onPressed: () => setState(() => it['status'] = 'Completed'),
              child: const Text('Complete'),
            ),
          );
        },
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemCount: _items.length,
      ),
    );
  }
}
