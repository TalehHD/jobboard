import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage(
                'assets/profil_resmi.png',
              ), // [cite: 79, 80]
            ),
            SizedBox(height: 10),
            Text(
              "Adınız Soyadınız",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ), // [cite: 81]
            Text("Berlin, Germany"),
            Text("Desired Position: Flutter Developer"),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "About me: Passionate about creating mobile apps.",
              ), // [cite: 82]
            ),
          ],
        ),
      ),
    );
  }
}
