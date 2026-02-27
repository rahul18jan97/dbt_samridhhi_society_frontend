import 'package:flutter/material.dart';
import 'lead_list_screen.dart';

class LeadStatusScreen extends StatelessWidget {
  const LeadStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final statuses = [
      {"title": "NEW", "color": Colors.blue},
      {"title": "FOLLOW_UP", "color": Colors.orange},
      {"title": "POSITIVE_CLOSURE", "color": Colors.green},
      {"title": "INVALID", "color": Colors.red},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Leads"), elevation: 0),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: statuses.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final status = statuses[index];
          final title = status["title"] as String;
          final color = status["color"] as Color;

          return InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => LeadListScreen(status: title)),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  /// Colored Indicator
                  Container(
                    width: 8,
                    height: 40,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),

                  const SizedBox(width: 16),

                  /// Status Text
                  Expanded(
                    child: Text(
                      title.replaceAll("_", " "),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 18,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
