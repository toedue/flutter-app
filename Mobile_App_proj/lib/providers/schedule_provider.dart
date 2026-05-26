import 'package:flutter/foundation.dart';

import '../models/schedule_model.dart';
import '../services/campus_api.dart';

class ScheduleProvider extends ChangeNotifier {
  List<ScheduleEntry> _entries = [];
  List<CalendarEvent> _events = [];
  String _selectedDay = 'Monday';
  bool _loading = false;
  String? _error;

  List<ScheduleEntry> get allEntries => List.unmodifiable(_entries);
  List<CalendarEvent> get calendarEvents => List.unmodifiable(_events);
  String get selectedDay => _selectedDay;
  bool get isLoading => _loading;
  String? get error => _error;

  List<ScheduleEntry> get todayEntries =>
      _entries.where((e) => e.day == _selectedDay).toList()
        ..sort((a, b) => a.startTime.compareTo(b.startTime));

  List<ScheduleEntry> get todaySchedule {
    final now = DateTime.now();
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    final dayName = days[now.weekday - 1];
    return _entries.where((e) => e.day == dayName).toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
  }

  Future<void> loadFromApi() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _entries = await CampusApi.fetchSchedules();
      _events = await CampusApi.fetchCalendar();
      _error = null;
    } on CampusApiException catch (e) {
      _error = e.message;
    }
    _loading = false;
    notifyListeners();
  }

  void setSelectedDay(String day) {
    _selectedDay = day;
    notifyListeners();
  }
}
