import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectSection extends StatelessWidget {
  const ProjectSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      color: Colors.white,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1500),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Judul di luar card
              const Text(
                "Projects",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Card besar berisi daftar project
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: const [
                      ProjectCard(
                        image: "assets/tugas.jpg",
                        title: "Project TA",
                        badge: "Web",
                        description:
                            "Sistem Tugas Akhir berbasis web ini cocok digunakan oleh Mahasiswa Akhir yang sedang melakukan penyusunan skripsi. Dengan web ini mahasiswa dan dosen lebih gampang untuk menjadwalkan sidang.",
                        link: "https://github.com/HidayatulUmmi/Project-TA.git",
                      ),
                      ProjectCard(
                        image: "assets/tiketbus.jpg",
                        title: "Pemesanan Tiket Bus",
                        badge: "Web",
                        description:
                            "Sistem pemesanan tiket bus berbasis web/mobile ini merupakan tugas kelompok, yang mana sistem ini memungkinkan pengguna memilih rute, jadwal, dan kursi, serta melakukan pembayaran secara online dengan mudah dan cepat.",
                        link: "https://github.com/Risk11/Kelompok_Tiga_Sistem_pemesanan_tiket_bus_real-time.git",
                      ),
                      ProjectCard(
                        image: "assets/jagung.jpg",
                        title: "Deteksi Penyakit Jagung",
                        badge: "Web App",
                        description:
                            "Mobile-based LMS for students to access learning materials. Includes wireframes, mockups, and interactive prototype.",
                        link: "https://github.com/HidayatulUmmi/Detesi-Penyakit-Jagung.git",
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final String image;
  final String title;
  final String badge;
  final String description;
  final String link;

  const ProjectCard({
    super.key,
    required this.image,
    required this.title,
    required this.badge,
    required this.description,
    required this.link,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image di atas
            Image.asset(
              image,
              width: double.infinity,
              height: 160,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title + Badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          badge,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Description singkat
                  Text(
                    description,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14, height: 1.5),
                  ),
                  const SizedBox(height: 12),

                  // Tombol View
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () async {
                        final uri = Uri.parse(link);
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(uri);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text("Tidak bisa membuka $link")),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text("View"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}