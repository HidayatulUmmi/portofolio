import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class JourneySection extends StatelessWidget {
  const JourneySection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        "title": "Studying",
        "company": "Politeknik Negeri Padang · Padang",
        "duration": "2022- Sekarang",
        "color": Colors.blue,
        "details": [
          "Belajar dan membuat sebuah website dari 0 hinggal berhasil di hosting",
          "Belajar mengelola database MySQL",
          "Belajar menggunakan framework Flutter untuk membuat aplikasi mobile",
        ],
      },
      {
        "title": "Apprenticeship",
        "company": "PT. Indiga · Bandung",
        "duration": "Agust 2025 - Sekarang",
        "color": Colors.green,
        "details": [
          "Mengembangkan dan menyesuaikan website WordPress sesuai kebutuhan klien.",
          "Mendeteksi dan memperbaiki bug untuk meningkatkan fungsi dan performa website.",
        ],
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      color: Colors.white,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1055),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Judul
              const Text(
                "Journey",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              )
                  .animate() // animasi judul
                  .fadeIn(duration: 600.ms)
                  .slideY(begin: -0.2, end: 0),

              const SizedBox(height: 30),

              // Card berisi timeline
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(items.length, (index) {
                      final i = items[index];
                      return _buildTimelineItem(
                        title: i["title"] as String,
                        company: i["company"] as String,
                        duration: i["duration"] as String,
                        color: i["color"] as Color,
                        details: i["details"] as List<String>?,
                      )
                          .animate() // animasi tiap item
                          .fadeIn(duration: 600.ms, delay: (index * 200).ms)
                          .slideX(begin: -0.2, end: 0, curve: Curves.easeOut);
                    }),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimelineItem({
    required String title,
    required String company,
    required String duration,
    required Color color,
    List<String>? details,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Garis timeline + titik
          Column(
            children: [
              Container(width: 2, height: 20, color: Colors.indigo),
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: color, width: 4),
                  shape: BoxShape.circle,
                ),
              ),
              Container(width: 2, height: 60, color: Colors.indigo),
            ],
          ),
          const SizedBox(width: 20),

          // Card kecil untuk tiap item
          Expanded(
            child: Card(
              elevation: 3,
              shadowColor: color.withOpacity(0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: EdgeInsets.zero,
              child: ExpansionTile(
                tilePadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                childrenPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      company,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      duration,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
                trailing: const Icon(Icons.keyboard_arrow_down),
                children: details != null
                    ? details
                        .map(
                          (d) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("• ",
                                    style: TextStyle(fontSize: 14)),
                                Expanded(
                                  child: Text(
                                    d,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList()
                    : [],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
