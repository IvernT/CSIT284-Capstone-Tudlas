import 'package:flutter/material.dart';
import 'announcement_list_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.campaign, size: 96, color: scheme.primary),
                const SizedBox(height: 24),
                Text('School Announcement Board',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 12),
                Text('Stay updated with the latest news from your school.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 40),
                FilledButton.icon(
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('View Announcements'),
                  onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const AnnouncementListScreen()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}