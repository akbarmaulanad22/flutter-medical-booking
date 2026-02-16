import 'package:flutter/material.dart';
import '../data/models/booking.dart';
import '../data/models/doctor.dart';
import '../data/models/schedule.dart';
import '../data/repositories/hospital_repository.dart';

class BookingViewModel extends ChangeNotifier {
  final HospitalRepository _repository;

  List<Booking> _bookings = [];
  bool _isLoading = false;
  bool _isProcessing = false; // For button loading state

  BookingViewModel(this._repository);

  // Filters
  String _searchQuery = '';
  DateTimeRange? _dateRange;
  BookingStatus? _statusFilter;

  List<Booking> get bookings => _bookings;

  List<Booking> get filteredBookings {
    return _bookings.where((booking) {
      bool matchesSearch =
          _searchQuery.isEmpty ||
          booking.doctorName.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ) ||
          booking.specialization.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );

      bool matchesDate = _dateRange == null;
      if (_dateRange != null) {
        final bDate = DateUtils.dateOnly(booking.date);
        final start = DateUtils.dateOnly(_dateRange!.start);
        final end = DateUtils.dateOnly(_dateRange!.end);
        matchesDate =
            (bDate.isAtSameMomentAs(start) || bDate.isAfter(start)) &&
            (bDate.isAtSameMomentAs(end) || bDate.isBefore(end));
      }

      bool matchesStatus =
          _statusFilter == null || booking.status == _statusFilter;

      return matchesSearch && matchesDate && matchesStatus;
    }).toList();
  }

  bool get isLoading => _isLoading;
  bool get isProcessing => _isProcessing;
  String get searchQuery => _searchQuery;
  DateTimeRange? get dateRange => _dateRange;
  BookingStatus? get statusFilter => _statusFilter;

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void updateDateRange(DateTimeRange? range) {
    _dateRange = range;
    notifyListeners();
  }

  void updateStatusFilter(BookingStatus? status) {
    _statusFilter = status;
    notifyListeners();
  }

  Future<void> fetchUserBookings(String userId) async {
    _setLoading(true);
    try {
      _bookings = await _repository.getUserBookings(userId);
    } catch (e) {
      debugPrint('Error fetching bookings: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> createBooking(
    String userId,
    Schedule schedule,
    Doctor doctor,
  ) async {
    _setProcessing(true);
    try {
      await _repository.createBooking(userId, schedule, doctor);
      await fetchUserBookings(userId); // Refresh list
      return true;
    } catch (e) {
      debugPrint('Error creating booking: $e');
      return false;
    } finally {
      _setProcessing(false);
    }
  }

  Future<bool> cancelBooking(String bookingId, String userId) async {
    _setProcessing(true);
    try {
      await _repository.cancelBooking(bookingId);
      await fetchUserBookings(userId);
      return true;
    } catch (e) {
      debugPrint('Error cancelling booking: $e');
      return false;
    } finally {
      _setProcessing(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setProcessing(bool value) {
    _isProcessing = value;
    notifyListeners();
  }
}
