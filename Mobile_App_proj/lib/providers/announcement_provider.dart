import 'package:flutter/foundation.dart';

import '../models/announcement_model.dart';
import '../models/user_role.dart';
import '../services/campus_api.dart';

class AnnouncementProvider extends ChangeNotifier {
  List<AnnouncementModel> _items = [];
  bool _loading = false;
  String? _error;
  String? _userId;

  List<AnnouncementModel> get all => List.unmodifiable(_items);
  List<AnnouncementModel> get unread => _items.where((a) => !a.isRead).toList();
  int get unreadCount => unread.length;
  List<AnnouncementModel> get pinned => _items.where((a) => a.isPinned).toList();
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> loadFromApi(String userId) async {
    _userId = userId;
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await CampusApi.fetchAnnouncements(userId);
      _error = null;
    } on CampusApiException catch (e) {
      _error = e.message;
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> markAsRead(String id) async {
    if (_userId == null) return;
    try {
      await CampusApi.markAnnouncementRead(_userId!, id);
      _items = _items.map((a) => a.id == id ? a.copyWith(isRead: true) : a).toList();
      notifyListeners();
    } on CampusApiException catch (e) {
      _error = e.message;
      notifyListeners();
    }
  }

  Future<void> markAllRead() async {
    if (_userId == null) return;
    try {
      await CampusApi.markAllAnnouncementsRead(_userId!);
      _items = _items.map((a) => a.copyWith(isRead: true)).toList();
      notifyListeners();
    } on CampusApiException catch (e) {
      _error = e.message;
      notifyListeners();
    }
  }

  Future<void> addAnnouncement({
    required String title,
    required String body,
    required String department,
    required String author,
    UserRole audience = UserRole.student,
    bool pin = false,
  }) async {
    try {
      await CampusApi.createAnnouncement({
        'title': title,
        'body': body,
        'department': department,
        'author': author,
        'is_pinned': pin,
        'target_audience': audience.name,
      });
      if (_userId != null) await loadFromApi(_userId!);
    } on CampusApiException catch (e) {
      _error = e.message;
      notifyListeners();
    }
  }

  Future<void> togglePin(String id) async {
    try {
      await CampusApi.toggleAnnouncementPin(id);
      if (_userId != null) await loadFromApi(_userId!);
    } on CampusApiException catch (e) {
      _error = e.message;
      notifyListeners();
    }
  }

  Future<void> deleteAnnouncement(String id) async {
    try {
      await CampusApi.deleteAnnouncement(id);
      if (_userId != null) await loadFromApi(_userId!);
    } on CampusApiException catch (e) {
      _error = e.message;
      notifyListeners();
    }
  }
}
