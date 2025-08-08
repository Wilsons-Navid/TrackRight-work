import 'package:flutter/material.dart';
import '../../core/widgets/app_card.dart';

class ReportListScreen extends StatelessWidget {
  const ReportListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: 10,
        itemBuilder: (context, i) => AppCard(
          onTap: () {},
          child: ListTile(
            title: Text('Report #${i + 1}'),
            subtitle: const Text('Suspicious activity near north trail'),
            trailing: const Icon(Icons.chevron_right),
          ),
        ),
      ),
    );
  }
}
