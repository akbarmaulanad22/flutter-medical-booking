import 'package:flutter/material.dart';
import '../data/models/doctor.dart';
import '../data/models/schedule.dart';
import '../data/repositories/hospital_repository.dart';

class HomeViewModel extends ChangeNotifier {
  final HospitalRepository _repository;

  List<Doctor> _doctors = [];
  List<Schedule> _schedules = [];
  bool _isLoading = false;

  // Filters
  DateTimeRange _selectedDateRange = DateTimeRange(
    start: DateTime.now(),
    end: DateTime.now().add(const Duration(days: 6)),
  );
  String _doctorSearchQuery = '';

  HomeViewModel(this._repository) {
    fetchInitialData();
  }

  List<Doctor> get doctors {
    if (_doctorSearchQuery.isEmpty) return _doctors;
    return _doctors
        .where(
          (doc) =>
              doc.name.toLowerCase().contains(
                _doctorSearchQuery.toLowerCase(),
              ) ||
              doc.specialization.toLowerCase().contains(
                _doctorSearchQuery.toLowerCase(),
              ),
        )
        .toList();
  }

  List<Doctor> get allDoctors => _doctors;

  List<Schedule> get schedules => _schedules;
  bool get isLoading => _isLoading;
  DateTimeRange get selectedDateRange => _selectedDateRange;
  String get doctorSearchQuery => _doctorSearchQuery;

  Future<void> fetchInitialData() async {
    _setLoading(true);
    try {
      _doctors = await _repository.getDoctors();
      await fetchSchedules();
    } catch (e) {
      debugPrint('Error fetching initial data: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> fetchSchedules() async {
    try {
      _schedules = await _repository.getSchedules(
        dateRange: _selectedDateRange,
      );
      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching schedules: $e');
    }
  }

  void updateDateRange(DateTimeRange range) {
    _selectedDateRange = range;
    fetchSchedules();
  }

  void updateSearchQuery(String query) {
    _doctorSearchQuery = query;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
