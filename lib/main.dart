import 'package:flutter/material.dart';

<<<<<<< HEAD
//import 'features/permission/permission_popup_step1';
import 'features/about/about_page.dart';
import 'features/help/help_page.dart';
=======
import 'privacy_center_page.dart';
>>>>>>> e251312 (Add Privacy Center page to safedial branch)

void main() {
  runApp(const SafeDialApp());
}

class SafeDialApp extends StatelessWidget {
  const SafeDialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeDial',
<<<<<<< HEAD
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SafeDial")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _navButton(context, "About Page", const AboutPage()),
          _navButton(context, "Help Page", const HelpPage()),
          // _navButton(context, "Premium Page", PremiumPage()),  ← add later
          // _navButton(context, "Wear OS Page", WearOsPage()),   ← add later
        ],
      ),
    );
  }

  Widget _navButton(BuildContext context, String label, Widget page) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton.icon(
        icon: const Icon(Icons.arrow_forward_ios),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        },
      ),
=======
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: Colors.blue,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.blue,
      ),
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: const PrivacyCenterPage(),
>>>>>>> e251312 (Add Privacy Center page to safedial branch)
    );
  }
}
