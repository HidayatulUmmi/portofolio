import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutMeSection extends StatelessWidget {
  const AboutMeSection({super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw "Tidak bisa membuka $url";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Judul
          const Text(
            "About Me",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "A quick insight into my background",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),

          // Card berisi foto + deskripsi
          Center(
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Foto
                    const CircleAvatar(
                      radius: 110,
                      backgroundImage: AssetImage("assets/profile.jpg"),
                    ),
                    const SizedBox(height: 20),

                    // Nama
                    const Text(
                      "HIDAYATUL UMMI",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Role
                    const Text(
                      "Software Engineer | UI/UX Designer | Web Developer",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),

                    // Deskripsi
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 990),
                      child: const Text(
                        "Saya merupakan mahasiswa aktif semester 6 Program Studi Teknologi Rekayasa Perangkat Lunak yang memiliki keinginan besar belajar dalam pengembangan aplikasi berbasis web dan android. Saya memiliki pengalaman dalam mengerjakan beberapa proyek praktikum dan tugas akhir semester. Sehingga saya terbiasa bekerja secara tim maupun individu, mampu beradaptasi dengan cepat, dan memiliki semangat belajar tinggi.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Tombol View CV
                    ElevatedButton(
                      onPressed: () {
                        _launchUrl("https://drive.google.com/file/d/1-8dK-3c0z2s0kjMceqR-7HAgNMyd4EPa/view?usp=sharing");
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text("View CV"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}