import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mənim Profilim")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Bura 'children' olmalı və 'const' silinməlidir
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/profil_resmi.png'),
            ),
            const SizedBox(height: 10),
            const Text(
              "Taleh Qurbanov",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Text("Baku, Azerbaijan"),
            const Text("Mobile Developer"),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "Mən Taleh, mobil tətbiq inkişaf etdiricisiyəm. Flutter və Dart ilə 3+ il təcrübəm var. İş axtarıram!",
              ),
            ),
            const SizedBox(height: 20),

            // Düymə burada:
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileDetailScreen(),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor:
                    Colors.white, // Düzgün yazılış: foregroundColor
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 5,
              ),
              child: const Text(
                "Profile Gir",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileDetailScreen extends StatelessWidget {
  const ProfileDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(
        255,
        170,
        170,
        170,
      ), // main.dart-dakı rənglə eyni
      appBar: AppBar(
        title: const Text("Mənim Məlumatlarım"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Yazıları sola düzür
          children: [
            const Text(
              "Şəxsi Məlumatlar",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            //Ad və soyad
            const ListTile(
              leading: Icon(Icons.person, color: Colors.blue),
              title: Text("Ad və Soyad"),
              subtitle: Text("Taleh Qurbanov"),
            ),

            // Ölkə hissəsi
            const ListTile(
              leading: Icon(Icons.public, color: Colors.blue),
              title: Text("Ölkə"),
              subtitle: Text("Azərbaycan"),
            ),

            // Şəhər hissəsi
            const ListTile(
              leading: Icon(Icons.location_city, color: Colors.blue),
              title: Text("Şəhər"),
              subtitle: Text("Bakı"),
            ),

            //Əlaqə nömrəsi
            const ListTile(
              leading: Icon(Icons.phone, color: Colors.blue),
              title: Text("Əlaqə Nömrəsi"),
              subtitle: Text("+994 00 00 00 00"),
            ),

            //E-mail
            const ListTile(
              leading: Icon(Icons.email, color: Colors.blue),
              title: Text("E-mail"),
              subtitle: Text("taleh@gmail.com"),
            ),

            //Doğum tarixi
            const ListTile(
              leading: Icon(Icons.cake, color: Colors.blue),
              title: Text("Doğum Tarixi"),
              subtitle: Text("08.06.2007"),
            ),
          ],
        ),
      ),
    );
  }
}
