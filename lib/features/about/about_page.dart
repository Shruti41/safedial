import 'package:flutter/material.dart';

import 'widgets/info_tile.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text("About SafeDial"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Theme.of(context).textTheme.bodyLarge?.color,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
              color: isDark ? Colors.grey[900] : Colors.grey[100],
              child: Column(
                children: const [
                  InfoTile(title: "Version", value: "v1.0.0 (abc123xyz)"),
                  Divider(height: 0),
                  InfoTile(title: "User ID", value: "123456789012345678"),
                  Divider(height: 0),
                  InfoTile(
                    title: "Debug ID",
                    value: "abcd1234-5678-efgh-9012-ijkl3456",
                  ),
                  Divider(height: 0),
                  InfoTile(
                    title: "Third party licences",
                    value:
                        "Attributions and special thanks to open source community",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text("Terms of Service"),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // open your Terms of Service URL
                // launchUrl(Uri.parse("https://yoursite.com/terms"));
              },
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Center(
                child: Text(
                  "Copyright © SafeDial Technologies\nAll rights reserved.\nSafeDial™ is a registered trademark.",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
