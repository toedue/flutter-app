import 'package:flutter/foundation.dart';

import '../models/schedule_model.dart';
import '../services/mock_data.dart';

class ScheduleProvider extends ChangeNotifier {
  List<ScheduleEntry> _entries = List.from(MockData.schedule);
  List<CalendarEvent> _events = List.from(MockData.calendarEvents);
  String _selectedDay = 'Monday';

  List<ScheduleEntry> get allEntries => List.unmodifiable(_entries);
  List<CalendarEvent> get calendarEvents => List.unmodifiable(_events);
  String get selectedDay => _selectedDay;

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

  void setSelectedDay(String day) {
    _selectedDay = day;
    notifyListeners();
  }

  void addEntry(ScheduleEntry entry) {
    _entries = [..._entries, entry];
    notifyListeners();
  }

  void removeEntry(String id) {
    _entries = _entries.where((e) => e.id != id).toList();
    notifyListeners();
  }
}
