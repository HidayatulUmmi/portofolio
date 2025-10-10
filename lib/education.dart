import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EducationSection extends StatefulWidget {
  const EducationSection({super.key});

  @override
  State<EducationSection> createState() => _EducationSectionState();
}

class _EducationSectionState extends State<EducationSection> {
  bool _showAll = false; // kontrol apakah semua sertifikat ditampilkan

  final List<Map<String, String>> certificates = [
    {
      "image": "assets/dicodingdasar.jpg",
      "link":
          "https://drive.google.com/file/d/1hoV6rJFpAs2r2lDl_92-naqlMz5J_ZDj/view?usp=sharing"
    },
    {
      "image": "assets/image.jpg",
      "link":
          "https://drive.google.com/file/d/1Z1vw8ZZMpokUDFRuWQ2YVbmEL7VcOaN_/view?usp=sharing"
    },
    {
      "image": "assets/oracle.jpg",
      "link":
          "https://drive.google.com/file/d/1FEP0FR9lv1aN-ra4UKPBvilBQhN6mhTK/view?usp=sharing"
    },
    {
      "image": "assets/oracle2.jpg",
      "link":
          "https://drive.google.com/file/d/1uGM0ZB3q_jADCnB9v3eBKUYzEJSzmOTH/view?usp=sharing"
    },
    {
      "image": "assets/anggota.jpg",
      "link":
          "https://drive.google.com/file/d/11FC8aVxcoU9okUy9Mom1F-vDa9f0iO9R/view?usp=sharing"
    },
     {
      "image": "assets/divhumas.jpg",
      "link":
          "https://drive.google.com/file/d/15scrA_NFZuClGgntFHXesEmwB46N9TT0/view?usp=sharing"
    },
      {
      "image": "assets/humas.jpg",
      "link":
          "https://drive.google.com/file/d/11Dof32elg0DdoEC3mRx-KRKvGCKARetw/view?usp=sharing"
    },
      {
      "image": "assets/sekretaris.jpg",
      "link":
          "https://drive.google.com/file/d/15uQ0aN6mKrKlolm2a6arLlY98viqMBjf/view?usp=sharing"
    },
    {
      "image": "assets/lomba.jpg",
      "link":
          "https://drive.google.com/file/d/11I44bn5LJMnrYzx-k0u6Rg10HLtleCOw/view?usp=sharing"
    },
    {
      "image": "assets/acara.jpg",
      "link":
          "https://drive.google.com/file/d/1mzpuMdhxXmZGeSa5UqxpULisLEvxsSm3/view?usp=sharing"
    },
     {
      "image": "assets/bendahara.jpg",
      "link":
          "https://drive.google.com/file/d/1Agt1-XmAyt4F2V5VpeFHY-lAUK4e5SNh/view?usp=sharing"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final visibleCertificates = _showAll
        ? certificates
        : certificates.take(3).toList(); 

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      color: Colors.grey[50],
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1500),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Judul section
              const Text(
                "Certificates",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Card besar membungkus semua certificate card
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      // Grid sertifikat
                      AnimatedSize(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                        child: Wrap(
                          spacing: 20,
                          runSpacing: 20,
                          children: visibleCertificates
                              .map((c) => CertificateCard(
                                    image: c["image"]!,
                                    link: c["link"]!,
                                  ))
                              .toList(),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Tombol show more / less
                      TextButton.icon(
                        onPressed: () {
                          setState(() {
                            _showAll = !_showAll;
                          });
                        },
                        icon: Icon(
                          _showAll
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: Colors.indigo,
                        ),
                        label: Text(
                          _showAll ? "Show Less" : "Show More",
                          style: const TextStyle(
                            color: Colors.indigo,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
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

class CertificateCard extends StatelessWidget {
  final String image;
  final String link;

  const CertificateCard({
    super.key,
    required this.image,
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
            // Gambar sertifikat
            Image.asset(
              image,
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: () async {
                    final uri = Uri.parse(link);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Tidak bisa membuka $link")),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text("View"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}