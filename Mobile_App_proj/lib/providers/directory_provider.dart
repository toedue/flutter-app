import 'package:flutter/foundation.dart';

import '../models/campus_location.dart';
import '../models/staff_model.dart';
import '../services/mock_data.dart';

class DirectoryProvider extends ChangeNotifier {
  List<StaffMember> _staff = List.from(MockData.staffDirectory);
  List<CampusLocation> _locations = List.from(MockData.campusLocations);
  String _staffQuery = '';
  String _locationQuery = '';
  String _locationCategory = 'All';

  String get locationCategory => _locationCategory;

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
    var list = _locations;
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
        ..._locations.map((l) => l.category).toSet(),
      ];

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
