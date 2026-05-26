import 'package:flutter/foundation.dart';

import '../models/campus_location.dart';
import '../models/staff_model.dart';
import '../services/campus_api.dart';

class DirectoryProvider extends ChangeNotifier {
  List<StaffMember> _staff = [];
  List<CampusLocation> _locations = [];
  String _staffQuery = '';
  String _locationQuery = '';
  String _locationCategory = 'All';
  bool _loading = false;
  String? _error;

  String get locationCategory => _locationCategory;
  bool get isLoading => _loading;
  String? get error => _error;

  List<StaffMember> get staff {
    if (_staffQuery.isEmpty) return List.unmodifiable(_staff);
    final q = _staffQuery.toLowerCase();
    return _staff
        .where((s) =>
            s.name.toLowerCase().contains(q) ||
            s.department.toLowerCase().contains(q) ||
            s.title.toLowerCase().contains(q))
        .toList();
  }

  List<CampusLocation> get locations {
    var list = _locations.where(_isAstuCampusPlace).toList();
    if (_locationCategory != 'All') {
      list = list.where((l) => l.category == _locationCategory).toList();
    }
    if (_locationQuery.isNotEmpty) {
      final q = _locationQuery.toLowerCase();
      list = list
          .where((l) =>
              l.name.toLowerCase().contains(q) ||
              l.building.toLowerCase().contains(q))
          .toList();
    }
    return list;
  }

  List<String> get locationCategories => [
        'All',
        ..._locations.where(_isAstuCampusPlace).map((l) => l.category).toSet(),
      ];

  static bool _isAstuCampusPlace(CampusLocation l) {
    final name = l.name.toUpperCase();
    final building = l.building.toUpperCase();
    return name.contains('ASTU') || building.contains('ASTU');
  }

  Future<void> loadFromApi() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _staff = await CampusApi.fetchStaff();
      _locations = await CampusApi.fetchLocations();
      _error = null;
    } on CampusApiException catch (e) {
      _error = e.message;
    }
    _loading = false;
    notifyListeners();
  }

  void setStaffQuery(String query) {
    _staffQuery = query;
    notifyListeners();
  }

  void setLocationQuery(String query) {
    _locationQuery = query;
    notifyListeners();
  }

  void setLocationCategory(String category) {
    _locationCategory = category;
    notifyListeners();
  }
}
