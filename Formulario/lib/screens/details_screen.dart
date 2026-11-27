import 'package:flutter/material.dart';
import '../model/job_opportunity_data.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.data});

  final JobOpportunityData data;

  @override
  Widget build(BuildContext context) {
    final exp = [
      if (data.flutter) 'Flutter',
      if (data.android) 'Android',
      if (data.ios) 'iOS',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Sharing opportunities')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Título: ${data.title}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 12),
            Text('Remoto: ${data.isRemote ? "Sí" : "No"}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 12),
            Text(
              'Coding experience in: ${exp.isEmpty ? "Ninguna" : exp.join(", ")}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 12),
            Text(
              'Salary: ${data.minSalary} - ${data.maxSalary}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 28),
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Volver'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}