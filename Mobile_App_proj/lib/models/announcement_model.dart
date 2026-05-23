import 'user_role.dart';

class AnnouncementModel {
  final String id;
  final String title;
  final String body;
  final String department;
  final String author;
  final DateTime publishedAt;
  final bool isPinned;
  final bool isRead;
  final UserRole targetAudience;

  const AnnouncementModel({
    required this.id,
    required this.title,
    required this.body,
    required this.department,
    required this.author,
    required this.publishedAt,
    this.isPinned = false,
    this.isRead = false,
    this.targetAudience = UserRole.student,
  });

  AnnouncementModel copyWith({bool? isRead, bool? isPinned}) {
    return AnnouncementModel(
      id: id,
      title: title,
      body: body,
      department: department,
      author: author,
      publishedAt: publishedAt,
      isPinned: isPinned ?? this.isPinned,
      isRead: isRead ?? this.isRead,
      targetAudience: targetAudience,
    );
  }
}
