import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/announcement_provider.dart';
import '../providers/assignment_provider.dart';
import '../providers/auth_provider.dart';
import '../providers/directory_provider.dart';
import '../providers/instructor_provider.dart';
import '../providers/schedule_provider.dart';
import 'campus_api.dart';

class AppDataLoader {
  static Future<String?> loadAll(BuildContext context) async {
    try {
      await CampusApi.ping().timeout(const Duration(seconds: 8));
    } on CampusApiException catch (e) {
      return e.message;
    } catch (_) {
      return 'Apache is OFF. Open XAMPP → Start Apache + MySQL → run COPY_API_TO_XAMPP.bat';
    }

    final userId = context.read<AuthProvider>().user?.id;
    if (userId == null) return 'Not logged in';

    final failed = <String>[];

    try {
      await context.read<ScheduleProvider>().loadFromApi();
    } catch (_) {
      failed.add('schedule');
    }

    try {
      await context.read<AnnouncementProvider>().loadFromApi(userId);
    } catch (_) {
      failed.add('announcements');
    }

    try {
      await context.read<AssignmentProvider>().loadFromApi();
    } catch (_) {
      failed.add('assignments');
    }

    try {
      await context.read<DirectoryProvider>().loadFromApi();
    } catch (_) {
      failed.add('directory');
    }

    try {
      await context.read<InstructorProvider>().loadFromApi();
    } catch (_) {
      failed.add('instructor data');
    }

    if (failed.isEmpty) return null;
    return 'Some data failed ($failed). Run COPY_API_TO_XAMPP.bat then tap Retry.';
  }
}
