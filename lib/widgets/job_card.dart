import 'package:flutter/material.dart';
import '../models/job.dart';

class JobCard extends StatelessWidget {
  final Job job;
  final VoidCallback onTap;

  const JobCard({super.key, required this.job, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        onTap: onTap, // Karta basınca detay açılır [cite: 67]
        title: Text(
          job.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("${job.company} - ${job.city}\n${job.salary}"),
        trailing: ElevatedButton(
          onPressed: () {
            // Başvur butonu [cite: 65, 66]
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Applied!")));
          },
          child: const Text("Apply"),
        ),
      ),
    );
  }
}
