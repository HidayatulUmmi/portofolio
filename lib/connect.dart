import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ConnectJourneySection extends StatelessWidget {
  const ConnectJourneySection({super.key});

  // fungsi untuk membuka link
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Tidak bisa membuka $url");
    }
  }

  @override
  Widget build(BuildContext context) {
    final contacts = [
      {
        "icon": Icons.email,
        "color": Colors.red,
        "title": "Email",
        "value": "mailto:hidayatulummi82@gmail.com",
        "display": "hidayatulummi82@gmail.com",
      },
      {
        "icon": FontAwesomeIcons.linkedin,
        "color": Colors.blue,
        "title": "LinkedIn",
        "value": "https://www.linkedin.com/in/hidayatul-ummi",
        "display": "linkedin.com/in/hidayatul-ummi/",
      },
      {
        "icon": FontAwesomeIcons.github,
        "color": Colors.black,
        "title": "GitHub",
        "value": "https://github.com/HidayatulUmmi",
        "display": "github.com/HidayatulUmmi",
      },
    ];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Let's Connect",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),

          // Card besar berisi kontak -> bisa discroll ke samping
          Center(
            child: SizedBox(
              height: 200, // tinggi card
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 20, horizontal: 20),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(contacts.length, (index) {
                        final c = contacts[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _buildContactItem(c),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // widget reusable untuk item kontak
  Widget _buildContactItem(Map<String, Object> c) {
    return SizedBox(
      width: 200,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: (c["color"] as Color).withOpacity(0.15),
            child: Icon(
              c["icon"] as IconData,
              color: c["color"] as Color,
              size: 24,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            c["title"] as String,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          InkWell(
            onTap: () => _launchURL(c["value"] as String),
            child: Text(
              c["display"] as String,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.blue,
                decoration: TextDecoration.underline,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}