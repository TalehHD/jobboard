import 'package:flutter/material.dart';
import '../data/jobs_data.dart';
import '../widgets/job_card.dart';
import 'job_detail_screen.dart';

class JobsScreen extends StatelessWidget {
  const JobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("İş Elanları")),
      body: ListView.builder(
        // Kaydırılabilir liste [cite: 64, 116]
        itemCount: allJobs.length,
        itemBuilder: (context, index) {
          final job = allJobs[index];
          return JobCard(
            job: job,
            onTap: () => Navigator.push(
              // Detay ekranına git [cite: 88, 107]
              context,
              MaterialPageRoute(
                builder: (context) => JobDetailScreen(job: job),
              ),
            ),
          );
        },
      ),
    );
  }
}
