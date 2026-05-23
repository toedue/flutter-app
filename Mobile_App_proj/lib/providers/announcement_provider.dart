import 'package:flutter/foundation.dart';

import '../models/announcement_model.dart';
import '../models/user_role.dart';
import '../services/mock_data.dart';

class AnnouncementProvider extends ChangeNotifier {
  List<AnnouncementModel> _items = MockData.announcements();

  List<AnnouncementModel> get all => List.unmodifiable(_items);

  List<AnnouncementModel> get unread =>
      _items.where((a) => !a.isRead).toList();

  int get unreadCount => unread.length;

  List<AnnouncementModel> get pinned =>
      _items.where((a) => a.isPinned).toList();

  void markAsRead(String id) {
    _items = _items
        .map((a) => a.id == id ? a.copyWith(isRead: true) : a)
        .toList();
    notifyListeners();
  }

  void markAllRead() {
    _items = _items.map((a) => a.copyWith(isRead: true)).toList();
    notifyListeners();
  }

  void addAnnouncement({
    required String title,
    required String body,
    required String department,
    required String author,
    UserRole audience = UserRole.student,
    bool pin = false,
  }) {
    final announcement = AnnouncementModel(
      id: 'a${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      body: body,
      department: department,
      author: author,
      publishedAt: DateTime.now(),
      isPinned: pin,
      targetAudience: audience,
    );
    _items = [announcement, ..._items];
    notifyListeners();
  }

  void togglePin(String id) {
    _items = _items
        .map((a) => a.id == id ? a.copyWith(isPinned: !a.isPinned) : a)
        .toList();
    notifyListeners();
  }

  void deleteAnnouncement(String id) {
    _items = _items.where((a) => a.id != id).toList();
    notifyListeners();
  }
}
