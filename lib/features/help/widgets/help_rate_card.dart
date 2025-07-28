import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpRateCard extends StatelessWidget {
  final bool isDark;

  const HelpRateCard({super.key, required this.isDark});

  void _launchPlayStore() async {
    const url =
        'https://play.google.com/store/apps/details?id=com.example.safedial'; // Replace with actual app ID
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isDark ? Colors.grey[900] : Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.star_rate, color: Colors.amber, size: 28),
        title: const Text(
          'Rate us on Google Play',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: const Text('Let others know what you think of SafeDial.'),
        trailing: Icon(
          Icons.open_in_new,
          color: Theme.of(context).primaryColor,
        ),
        onTap: _launchPlayStore,
      ),
    );
  }
}
