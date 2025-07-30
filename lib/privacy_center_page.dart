import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class PrivacyCenterPage extends StatefulWidget {
  const PrivacyCenterPage({super.key});

  @override
  State<PrivacyCenterPage> createState() => _PrivacyCenterPageState();
}

class _PrivacyCenterPageState extends State<PrivacyCenterPage> {
  final Map<String, bool> _switchStates = {
    "Availability": true,
    "Profile view notifications": true,
    "View profiles privately": false,
    "Search profiles privately": false,
    "Share fraud messages automatically": true,
    "Social graph": true,
    "Verified business call logs": true,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Privacy Center"),
        backgroundColor: theme.colorScheme.surface,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle("Activity"),
            _switchTile(
              title: "Availability",
              subtitle:
                  "Show other SafeDial users that I am busy during phone calls (3G / Wi-Fi needed) and silent mode.",
            ),
            _switchTile(
              title: "Profile view notifications",
              subtitle: "Get a notification when someone views your profile.",
            ),
            _switchTile(
              title: "View profiles privately",
              subtitle: "Do not inform others when I view their profile.",
            ),
            _switchTile(
              title: "Search profiles privately",
              subtitle: "Do not inform others when I search their profile.",
            ),
            const SizedBox(height: 8),
            _sectionTitle("Ads & Fraud Protection"),
            _descriptionTile(
              title: "Control how ads appear to you",
              subtitle:
                  "Uses profile data, device info and usage data to influence the ads shown.",
            ),
            _switchTile(
              title: "Share fraud messages automatically",
              subtitle:
                  "Automatically share messages detected as fraud to help improve fraud detection.",
            ),
            _switchTile(
              title: "Social graph",
              subtitle:
                  "Allow SafeDial to analyse my call patterns to improve spam detection and provide additional information on incoming calls.",
            ),
            _switchTile(
              title: "Verified business call logs",
              subtitle:
                  "Share call log of verified business call I receive with such verified business for its internal analytics purposes.",
            ),
            const SizedBox(height: 5),
            _sectionTitle("Manage my data"),
            _simpleButton("Download my profile data"),
            _simpleButton("Manage comments"),
            _simpleButton("Rectify my data"),
            _simpleButton("Authorised Apps"),
            _simpleButton("Change my phone number"),
            _simpleButton("Deactivate my account"),
            _simpleButton("Privacy Policy"),
            _simpleButton("Publication Certificate"),
            const SizedBox(height: 3),
            Center(
              child: Text(
                "Changes may take some time to be applied",
                style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 14),
          ],
        ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        title,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _switchTile({required String title, required String subtitle}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 5),
      child: SwitchListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        value: _switchStates[title] ?? false,
        onChanged: (val) {
          setState(() {
            _switchStates[title] = val;
          });
        },
        contentPadding: const EdgeInsets.symmetric(horizontal: 14),
      ),
    );
  }

  Widget _descriptionTile({required String title, required String subtitle}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 5),
      child: ListTile(title: Text(title), subtitle: Text(subtitle)),
    );
  }

  Widget _simpleButton(String label) {
    return Card(
      margin: const EdgeInsets.only(bottom: 4),
      child: ListTile(
        title: Text(label),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: () {},
      ),
    );
  }
}
