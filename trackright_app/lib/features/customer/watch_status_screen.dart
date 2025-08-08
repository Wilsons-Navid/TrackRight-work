import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:go_router/go_router.dart';

class CustomerWatchStatusScreen extends StatefulWidget {
  const CustomerWatchStatusScreen({super.key});
  @override State<CustomerWatchStatusScreen> createState() => _CustomerWatchStatusScreenState();
}

class _CustomerWatchStatusScreenState extends State<CustomerWatchStatusScreen> {
  final _deliveryIdCtrl = TextEditingController(text: '1234');

  Future<void> _subscribe() async {
    final id = _deliveryIdCtrl.text.trim();
    if (id.isEmpty) return;
    try { await FirebaseMessaging.instance.subscribeToTopic('delivery-$id'); } catch (_) {}
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Subscribed to #$id')));
  }

  Future<void> _openMap() async {
    final id = _deliveryIdCtrl.text.trim();
    if (!mounted || id.isEmpty) return;
    context.go('/map', extra: {'deliveryId': id});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Customer – Watch Status')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(controller: _deliveryIdCtrl, decoration: const InputDecoration(labelText: 'Delivery ID')),
            const SizedBox(height: 12),
            FilledButton(onPressed: _subscribe, child: const Text('Subscribe to Updates')),
            const SizedBox(height: 8),
            OutlinedButton(onPressed: _openMap, child: const Text('Open Live Map')),
          ],
        ),
      ),
    );
  }
}
