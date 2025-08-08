import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About TrackRight')),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Text('TrackRight helps businesses log sales & deliveries, drivers update status, '
            'and customers watch delivery status via in-app notifications.'),
      ),
    );
  }
}
