import 'package:flutter/material.dart';
import '../models/job.dart';

class JobDetailScreen extends StatelessWidget {
  final Job job;

  const JobDetailScreen({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          job.title,
        ), // AppBar'da geri butonu otomatik oluşur [cite: 71]
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // İş Bilgileri
            Text(
              job.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              job.company,
              style: const TextStyle(fontSize: 20, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on, size: 16),
                Text(" ${job.city}"),
                const SizedBox(width: 20),
                const Icon(Icons.payments, size: 16),
                Text(" ${job.salary}"),
              ],
            ),
            const Divider(height: 32),

            // Çalışma Tipi (Full-time / Part-time) [cite: 76]
            const Text(
              "Schedule Type",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(job.schedule),
            const SizedBox(height: 16),

            // İş Açıklaması [cite: 73]
            const Text(
              "Description",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(job.description),

            const SizedBox(height: 40),

            // Başvuru Butonu [cite: 75]
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey, // Düymənin arxa fon rəngi (Boz)
                  foregroundColor:
                      Colors.white, // Düymənin üzərindəki yazının rəngi (Ağ)
                  padding: const EdgeInsets.all(16),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Müraciət uğurla göndərildi!"),
                    ),
                  );
                },
                child: const Text("İndi müraciət edin"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
