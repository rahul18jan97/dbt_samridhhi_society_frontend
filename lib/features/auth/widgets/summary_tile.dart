import 'package:flutter/material.dart';

class SummaryTile extends StatelessWidget {
  final String label;
  final dynamic value;

  const SummaryTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(label, style: const TextStyle(fontSize: 12)),
        trailing: Text('$value', style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}
