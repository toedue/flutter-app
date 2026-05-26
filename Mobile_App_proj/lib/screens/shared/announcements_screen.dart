import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/announcement_model.dart';
import '../../providers/announcement_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/user_role.dart';
import '../../widgets/announcement_card.dart';
import '../../widgets/announcement_detail_sheet.dart';
import '../../widgets/section_header.dart';
import 'post_announcement_screen.dart';

class AnnouncementsScreen extends StatelessWidget {
  final bool isAdminView;

  const AnnouncementsScreen({super.key, this.isAdminView = false});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AnnouncementProvider>();
    final user = context.watch<AuthProvider>().user;
    final canPost = user?.role == UserRole.instructor || user?.role == UserRole.admin;
    final pinned = provider.pinned;
    final rest = provider.all.where((a) => !a.isPinned).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Announcements'),
        actions: [
          if (provider.unreadCount > 0)
            TextButton(
              onPressed: provider.markAllRead,
              child: const Text('Mark all read', style: TextStyle(color: Colors.white70)),
            ),
        ],
      ),
      floatingActionButton: canPost
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PostAnnouncementScreen()),
              ),
              icon: const Icon(Icons.add),
              label: const Text('Post'),
            )
          : null,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (pinned.isNotEmpty) ...[
                const SectionHeader(title: 'Pinned'),
                ...pinned.map((a) => _buildCard(context, a, provider)),
                const SizedBox(height: 8),
              ],
              SectionHeader(title: 'All Updates (${provider.all.length})'),
              if (rest.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(child: Text('No announcements yet')),
                )
              else
                ...rest.map((a) => _buildCard(context, a, provider)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context,
    AnnouncementModel a,
    AnnouncementProvider provider,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AnnouncementCard(
        announcement: a,
        showAdminActions: isAdminView,
        onTap: () {
          provider.markAsRead(a.id);
          _showDetail(context, a);
        },
        onPin: () => provider.togglePin(a.id),
        onDelete: () => provider.deleteAnnouncement(a.id),
      ),
    );
  }

  void _showDetail(BuildContext context, AnnouncementModel a) {
    AnnouncementDetailSheet.show(context, a);
  }
}
