import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/announcement_provider.dart';
import '../../providers/auth_provider.dart';

class PostAnnouncementScreen extends StatefulWidget {
  const PostAnnouncementScreen({super.key});

  @override
  State<PostAnnouncementScreen> createState() => _PostAnnouncementScreenState();
}

class _PostAnnouncementScreenState extends State<PostAnnouncementScreen> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  final _deptController = TextEditingController();
  bool _pin = false;

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _deptController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_titleController.text.trim().isEmpty || _bodyController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Title and message are required')),
      );
      return;
    }
    final user = context.read<AuthProvider>().user!;
    context.read<AnnouncementProvider>().addAnnouncement(
          title: _titleController.text.trim(),
          body: _bodyController.text.trim(),
          department: _deptController.text.trim().isEmpty
              ? user.department
              : _deptController.text.trim(),
          author: user.name,
          pin: _pin,
        );
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Announcement published')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post Announcement')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _deptController,
            decoration: const InputDecoration(
              labelText: 'Department (optional)',
              hintText: 'e.g. CSE Department',
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _bodyController,
            maxLines: 6,
            decoration: const InputDecoration(
              labelText: 'Message',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Pin this announcement'),
            value: _pin,
            onChanged: (v) => setState(() => _pin = v),
          ),
          const SizedBox(height: 24),
          FilledButton(onPressed: _submit, child: const Text('Publish')),
        ],
      ),
    );
  }
}
