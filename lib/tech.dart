import 'package:flutter/material.dart';

class TechnologiesSection extends StatelessWidget {
  const TechnologiesSection({super.key});

  final List<Map<String, String>> technologies = const [
    {"name": "JavaScript", "asset": "assets/javascript.jpg"},
    {"name": "Laravel", "asset": "assets/laravel.jpg"},
    {"name": "PHP", "asset": "assets/php.jpg"},
    {"name": "HTML", "asset": "assets/html.jpg"},
    {"name": "CSS", "asset": "assets/css.jpg"},
    {"name": "MySQL", "asset": "assets/mysql.jpg"},
    {"name": "Figma", "asset": "assets/figma.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Judul
          const Text(
            "Technologies",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Technologies I work with to bring ideas to life",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),

          // Card luar tetap besar
          Center(
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      int crossAxisCount = 7;

                      if (constraints.maxWidth < 600) {
                        crossAxisCount = 2; // HP
                      } else if (constraints.maxWidth < 900) {
                        crossAxisCount = 3; // Tablet
                      }

                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 12, // jarak antar card dalam lebih rapat
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.85, // biar card lebih proporsional
                        ),
                        itemCount: technologies.length,
                        itemBuilder: (context, index) {
                          final tech = technologies[index];
                          return Card(
                            elevation: 3,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    tech["asset"]!,
                                    height: 60, // logo lebih besar
                                    width: 60,
                                    fit: BoxFit.contain,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    tech["name"]!,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
