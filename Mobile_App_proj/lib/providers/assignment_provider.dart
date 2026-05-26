import 'package:flutter/foundation.dart';

import '../models/assignment_model.dart';
import '../services/campus_api.dart';

/// Shared assignment list from MySQL (instructor creates, students read).
class AssignmentProvider extends ChangeNotifier {
  List<AssignmentModel> _assignments = [];
  bool _loading = false;
  String? _error;

  List<AssignmentModel> get assignments => List.unmodifiable(_assignments);
  bool get isLoading => _loading;
  String? get error => _error;

  int get dueSoonCount =>
      _assignments.where((a) => !a.isOverdue).length;

  List<AssignmentModel> get upcoming {
    final list = List<AssignmentModel>.from(_assignments);
    list.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return list;
  }

  Future<void> loadFromApi() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _assignments = await CampusApi.fetchAssignments();
      _error = null;
    } on CampusApiException catch (e) {
      _error = e.message;
      _assignments = [];
    } catch (e) {
      _error = e.toString();
      _assignments = [];
    }
    _loading = false;
    notifyListeners();
  }
}
