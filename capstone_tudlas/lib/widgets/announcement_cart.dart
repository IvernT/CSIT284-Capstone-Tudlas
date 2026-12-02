import 'package:capstone_tudlas/screens/announcement_datail_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/announcement.dart';

class AnnouncementCard extends StatelessWidget {
  final Announcement announcement;
  final bool isAdmin;
  const AnnouncementCard(
      {super.key, required this.announcement, this.isAdmin = false});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card.filled(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: scheme.primaryContainer,
          child: Icon(Icons.campaign, color: scheme.onPrimaryContainer),
        ),
        title: Text(announcement.title,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(announcement.body,
              maxLines: 2, overflow: TextOverflow.ellipsis),
        ),
        trailing: Text(
          DateFormat('MMM d').format(announcement.datePosted),
          style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w500),
        ),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AnnouncementDetailScreen(
                announcement: announcement, isAdmin: isAdmin),
          ),
        ),
      ),
    );
  }
}