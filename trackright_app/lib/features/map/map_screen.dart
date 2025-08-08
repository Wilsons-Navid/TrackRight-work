import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:dio/dio.dart';
import '../../core/services/api_client.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key, this.initialId});
  final String? initialId;
  @override State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final _controller = Completer<GoogleMapController>();
  final _poly = <LatLng>[];
  final _markers = <Marker>{};
  Timer? _poll;
  late final TextEditingController _deliveryIdCtrl;

  @override
  void initState() {
    super.initState();
    _deliveryIdCtrl = TextEditingController(text: widget.initialId ?? '');
    if ((widget.initialId ?? '').isNotEmpty) {
      Future.microtask(_startWatch);
    }
  }

  @override
  void dispose() { _poll?.cancel(); _deliveryIdCtrl.dispose(); super.dispose(); }

  Future<void> _startWatch() async {
    final id = _deliveryIdCtrl.text.trim();
    if (id.isEmpty) return;
    _poll?.cancel();
    _poll = Timer.periodic(const Duration(seconds: 10), (_) => _fetchTrack(id));
    await _fetchTrack(id);
  }

  Future<void> _fetchTrack(String id) async {
    try {
      final res = await ApiClient.instance.get('/deliveries/%s/track'.replaceFirst('%s', id));
      final List data = res.data as List; // [{lat,lng,ts}, ...]
      if (data.isEmpty) return;
      _poly
        ..clear()
        ..addAll(data.map((e) => LatLng((e['lat'] as num).toDouble(), (e['lng'] as num).toDouble())));
      _markers
        ..clear()
        ..add(Marker(markerId: const MarkerId('start'), position: _poly.first))
        ..add(Marker(markerId: const MarkerId('now'), position: _poly.last));
      if (!mounted) return;
      setState(() {});
      final c = await _controller.future;
      await c.animateCamera(CameraUpdate.newLatLngZoom(_poly.last, 14));
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Map')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Expanded(child: TextField(controller: _deliveryIdCtrl, decoration: const InputDecoration(labelText: 'Delivery ID'))),
            const SizedBox(width: 8),
            FilledButton(onPressed: _startWatch, child: const Text('Watch')),
          ]),
        ),
        Expanded(
          child: GoogleMap(
            initialCameraPosition: const CameraPosition(target: LatLng(0,0), zoom: 3),
            onMapCreated: (c) => _controller.complete(c),
            polylines: { Polyline(polylineId: const PolylineId('route'), points: _poly, width: 5) },
            markers: _markers,
            myLocationEnabled: true,
          ),
        ),
      ]),
    );
  }
}
