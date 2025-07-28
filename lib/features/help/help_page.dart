import 'package:flutter/material.dart';
//import 'package:help_page/features/help/widgets/help_rate_card.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Help'),
        leading: const BackButton(),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionCard(
            title: 'Support',
            children: [
              _helpTile(Icons.chat_bubble_outline, 'Chat with us'),
              _helpTile(Icons.help_outline, 'FAQ'),
              _helpTile(Icons.feedback_outlined, 'Send feedback'),
              _helpTile(Icons.groups_outlined, 'SafeDial community'),
            ],
          ),
          const SizedBox(height: 16),
          //HelpRateCard(isDark: isDark),
        ],
      ),
    );
  }

  Widget _sectionCard({required String title, required List<Widget> children}) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 6,
              ),
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _helpTile(IconData icon, String label) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      trailing: const Icon(Icons.keyboard_arrow_right),
      onTap: () {
        // TODO: Add navigation
      },
    );
  }
}
