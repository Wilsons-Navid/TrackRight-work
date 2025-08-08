import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../../core/services/api_client.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';

class DriverUpdateScreen extends StatefulWidget {
  const DriverUpdateScreen({super.key});
  @override State<DriverUpdateScreen> createState() => _DriverUpdateScreenState();
}

class _DriverUpdateScreenState extends State<DriverUpdateScreen> {
  final _deliveryIdCtrl = TextEditingController(text: '1234');
  final _delayReasonCtrl = TextEditingController();
  bool _tracking = false;
  StreamSubscription<Position>? _sub;

  Future<void> _ensureTopic(String id) async {
    try { await FirebaseMessaging.instance.subscribeToTopic('delivery-$id'); } catch (_) {}
  }

  Future<bool> _ensureLocationPerms() async {
    LocationPermission p = await Geolocator.checkPermission();
    if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
    if (p == LocationPermission.deniedForever) return false;
    return await Geolocator.isLocationServiceEnabled();
  }

  Future<void> _startTracking(String id) async {
    if (!await _ensureLocationPerms()) return;
    _sub?.cancel();
    _sub = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, distanceFilter: 10),
    ).listen((pos) async {
      try {
        await ApiClient.instance.post('/deliveries/$id/location', data: {
          'lat': pos.latitude,
          'lng': pos.longitude,
          'ts': DateTime.now().toIso8601String(),
        });
      } catch (_) {}
    });
    setState(() => _tracking = true);
  }

  Future<void> _stopTracking() async {
    await _sub?.cancel();
    setState(() => _tracking = false);
  }

  Future<void> _updateStatus(String status) async {
    final id = _deliveryIdCtrl.text.trim();
    if (id.isEmpty) return;
    await _ensureTopic(id);
    await ApiClient.instance.post('/deliveries/$id/status', data: {'status': status});
    if (status == 'in_transit') {
      await _startTracking(id);
    } else if (status == 'delivered') {
      await _stopTracking();
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Delivery #$id → $status')));
  }

  Future<void> _reportDelay() async {
    final id = _deliveryIdCtrl.text.trim();
    final reason = _delayReasonCtrl.text.trim();
    if (id.isEmpty || reason.isEmpty) return;
    await _ensureTopic(id);
    await ApiClient.instance.post('/deliveries/$id/delay', data: {'reason': reason});
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Delay reported for #$id')));
  }

  void _watchOnMap() {
    final id = _deliveryIdCtrl.text.trim();
    if (id.isEmpty) return;
    context.go('/map', extra: {'deliveryId': id});
  }

  @override
  void dispose() {
    _deliveryIdCtrl.dispose();
    _delayReasonCtrl.dispose();
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Driver – Update Status')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(controller: _deliveryIdCtrl, decoration: const InputDecoration(labelText: 'Delivery ID')),
          const SizedBox(height: 12),
          FilledButton(onPressed: () => _updateStatus('in_transit'), child: const Text('Mark In Transit')).animate().fadeIn(),
          const SizedBox(height: 12),
          FilledButton(onPressed: () => _updateStatus('delivered'), child: const Text('Mark Delivered')),
          const SizedBox(height: 24),
          TextField(controller: _delayReasonCtrl, decoration: const InputDecoration(labelText: 'Delay reason')),
          const SizedBox(height: 8),
          FilledButton.tonal(onPressed: _reportDelay, child: const Text('Report Delay')),
          const SizedBox(height: 20),
          Row(children: [
            const Text('Tracking:'), const SizedBox(width: 8),
            Icon(_tracking ? Icons.gps_fixed : Icons.gps_off),
          ]),
          const SizedBox(height: 20),
          OutlinedButton.icon(onPressed: _watchOnMap, icon: const Icon(Icons.map), label: const Text('Watch on Map')),
        ],
      ),
    );
  }
}
