import 'package:capstone_tudlas/widgets/announcement_cart.dart';
import 'package:flutter/material.dart';
import '../models/announcement.dart';
import '../services/announcement_service.dart';
import 'announcement_form_screen.dart';
import '../theme/app_theme.dart';

class AnnouncementListScreen extends StatefulWidget {
  const AnnouncementListScreen({super.key});

  @override
  State<AnnouncementListScreen> createState() => _AnnouncementListScreenState();
}

class _AnnouncementListScreenState extends State<AnnouncementListScreen> {
  final _service = AnnouncementService();
  bool _isAdmin = false;
  String _query = '';

  void _snack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _toggleAdmin() async {
    if (_isAdmin) {
      setState(() => _isAdmin = false);
      _snack('Admin mode off');
      return;
    }
    final controller = TextEditingController();
    final pin = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Admin PIN'),
        content: TextField(
          controller: controller,
          obscureText: true,
          keyboardType: TextInputType.number,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Enter PIN'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text),
            child: const Text('Enter'),
          ),
        ],
      ),
    );
    if (pin == null) return; // cancelled
    if (pin == '1234') {
      setState(() => _isAdmin = true);
      _snack('Admin mode on');
    } else {
      _snack('Incorrect PIN');
    }
  }

  Future<void> _seed() async {
    try {
      await _service.seed();
      _snack('Seeded 10 announcements');
    } catch (e) {
      _snack('Seed failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(_isAdmin ? 'Admin Mode' : 'School Announcements'),
        backgroundColor: _isAdmin ? scheme.tertiary : null,
        foregroundColor: _isAdmin ? scheme.onTertiary : null,
        actions: [
          IconButton(
            icon: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            tooltip: 'Toggle dark mode',
            onPressed: toggleTheme,
          ),
          if (_isAdmin)
            IconButton(
              icon: const Icon(Icons.cloud_upload),
              tooltip: 'Seed sample data',
              onPressed: _seed,
            ),
          IconButton(
            icon: Icon(_isAdmin ? Icons.lock_open : Icons.lock),
            tooltip: _isAdmin ? 'Exit admin mode' : 'Admin login',
            onPressed: _toggleAdmin,
          ),
        ],
      ),
      body: Column(
        children: [
          if (_isAdmin)
            Container(
              width: double.infinity,
              color: scheme.tertiaryContainer,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Icon(
                    Icons.admin_panel_settings,
                    size: 18,
                    color: scheme.onTertiaryContainer,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'You can post, edit, and delete announcements',
                    style: TextStyle(color: scheme.onTertiaryContainer),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search announcements',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
            ),
          ),
          Expanded(
            child: StreamBuilder<List<Announcement>>(
              stream: _service.getAnnouncements(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final items = snapshot.data!
                    .where(
                      (a) =>
                          a.title.toLowerCase().contains(_query) ||
                          a.body.toLowerCase().contains(_query),
                    )
                    .toList();
                if (items.isEmpty) {
                  return Center(
                    child: Text(
                      _query.isEmpty
                          ? 'No announcements yet.'
                          : 'No results for "$_query"',
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, i) => AnnouncementCard(
                    announcement: items[i],
                    isAdmin: _isAdmin,
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: _isAdmin
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: const Text('Post'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AnnouncementFormScreen(),
                ),
              ),
            )
          : null,
    );
  }
}
