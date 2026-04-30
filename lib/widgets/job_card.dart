import 'package:flutter/material.dart';
import '../models/job.dart';

class JobCard extends StatelessWidget {
  final Job job;
  final VoidCallback onTap;

  const JobCard({super.key, required this.job, required this.onTap});

  // ... importlar aynı kalıyor

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        onTap: onTap,
        // 1. ADIM: Başlık kısmını sadeleştirdik (Alev buradan kalktı)
        title: Text(
          job.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        // 2. ADIM: Subtitle kısmını komple değiştirdik
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("${job.company} - ${job.city}"),
            const SizedBox(height: 4), // Araya minik bir boşluk
            Row(
              children: [
                Text(
                  job.salary,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                // 3. ADIM: Eğer acilse maaşın hemen sağına alevi ekledik 🔥
                if (job.isUrgent) ...[
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.local_fire_department,
                    color: Colors.orange,
                    size: 18,
                  ),
                ],
              ],
            ),
          ],
        ),
        trailing: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 192, 189, 189),
            foregroundColor: Colors.white,
          ),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Müraciət uğurla göndərildi!")),
            );
          },
          child: const Text("Müraciət Et"),
        ),
      ),
    );
  }
}
