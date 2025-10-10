import 'package:flutter/material.dart';
import 'package:portofolio/tech.dart';
import 'aboutmesection.dart';
import 'journey.dart';
import 'projectsection.dart';
import 'connect.dart';
import 'education.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hidayatul Ummi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      home: const PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _journeyKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _techKey = GlobalKey();
  final GlobalKey _connectKey = GlobalKey();
  final GlobalKey _educationKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    Navigator.pop(context);
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 800;

    return Scaffold(
      appBar: AppBar(
        title: const Text("HIDAYATUL UMMI"),
        centerTitle: false,
        actions: isMobile
            ? null
            : [
                TextButton(
                  onPressed: () => _scrollToSection(_heroKey),
                  child: const Text("Hero", style: TextStyle(color: Colors.white)),
                ),
                TextButton(
                  onPressed: () => _scrollToSection(_aboutKey),
                  child: const Text("About", style: TextStyle(color: Colors.white)),
                ),
                TextButton(
                  onPressed: () => _scrollToSection(_journeyKey),
                  child: const Text("Journey", style: TextStyle(color: Colors.white)),
                ),
                TextButton(
                  onPressed: () => _scrollToSection(_projectsKey),
                  child: const Text("Projects", style: TextStyle(color: Colors.white)),
                ),
                 TextButton(
                  onPressed: () => _scrollToSection(_educationKey),
                  child: const Text("Certificates", style: TextStyle(color: Colors.white)),
                ),
                TextButton(
                  onPressed: () => _scrollToSection(_techKey),
                  child: const Text("Tech", style: TextStyle(color: Colors.white)),
                ),
                TextButton(
                  onPressed: () => _scrollToSection(_connectKey),
                  child: const Text("Connect", style: TextStyle(color: Colors.white)),
                ),
              ],
      ),

      // Drawer khusus mobile
      drawer: isMobile
          ? Drawer(
              child: ListView(
                children: [
                  const DrawerHeader(
                    decoration: BoxDecoration(color: Colors.indigo),
                    child: Text(
                      "Menu",
                      style: TextStyle(color: Colors.white, fontSize: 22),
                    ),
                  ),
                  ListTile(
                    title: const Text("Hero"),
                    onTap: () => _scrollToSection(_heroKey),
                  ),
                  ListTile(
                    title: const Text("About"),
                    onTap: () => _scrollToSection(_aboutKey),
                  ),
                  ListTile(
                    title: const Text("Journey"),
                    onTap: () => _scrollToSection(_journeyKey),
                  ),
                  ListTile(
                    title: const Text("Projects"),
                    onTap: () => _scrollToSection(_projectsKey),
                  ),
                  ListTile(
                    title: const Text("Certificates"),
                    onTap: () => _scrollToSection(_educationKey),
                  ),
                  ListTile(
                    title: const Text("Tech"),
                    onTap: () => _scrollToSection(_techKey),
                  ),
                  ListTile(
                    title: const Text("Connect"),
                    onTap: () => _scrollToSection(_connectKey),
                  ),
                ],
              ),
            )
          : null,

      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            Container(
              key: _heroKey,
              height: isMobile ? 300 : 500, // responsif
              color: Colors.indigo[50],
              alignment: Alignment.center,
              padding: const EdgeInsets.all(16),
              child: Text(
                "WEB DEVELOPER & UI UX DESIGNER",
                
                style: TextStyle(
                  fontSize: isMobile ? 28 : 60, // responsif
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo[900],
                ),
                textAlign: TextAlign.center,
              ),
            ),

            Container(key: _aboutKey, color: Colors.white, child: const AboutMeSection()),
            Container(key: _journeyKey, color: Colors.indigo[50], child: const JourneySection()),
            Container(key: _projectsKey, color: Colors.indigo[50], child: const ProjectSection()),
            Container(key: _educationKey, color: Colors.indigo[50], child: const EducationSection()),
            Container(key: _techKey, color: Colors.indigo[50], child: const TechnologiesSection()),
            Container(key: _connectKey, color: Colors.indigo[50], child: const ConnectJourneySection()),

            // Footer
            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.indigo[900],
              width: double.infinity,
              child: const Text(
                "© 2025 Hidayatul Ummi",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}