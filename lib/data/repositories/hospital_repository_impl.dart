import 'dart:async';
import 'package:uuid/uuid.dart';
import '../models/doctor.dart';
import '../models/schedule.dart';
import '../models/booking.dart';
import '../models/user.dart';
import '../services/mock_data_service.dart';
import 'hospital_repository.dart';
import 'package:flutter/material.dart';

class HospitalRepositoryImpl implements HospitalRepository {
  final MockDataService _mockDataService;

  // In-memory storage for the session
  late List<Schedule> _schedules;
  final List<Booking> _bookings = [];
  late User _currentUser;

  HospitalRepositoryImpl({MockDataService? mockDataService})
    : _mockDataService = mockDataService ?? MockDataService() {
    _schedules = _mockDataService.generateSchedules();
    _currentUser = _mockDataService.currentUser;
  }

  @override
  Future<List<Doctor>> getDoctors() async {
    await Future.delayed(
      const Duration(milliseconds: 500),
    ); // Simulate network delay
    return _mockDataService.doctors;
  }

  @override
  Future<List<Schedule>> getSchedules({
    String? doctorId,
    DateTimeRange? dateRange,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _schedules.where((schedule) {
      bool matchesDoctor = doctorId == null || schedule.doctorId == doctorId;
      bool matchesDate = true;
      if (dateRange != null) {
        // Check if schedule date is within range (inclusive)
        final sDate = DateUtils.dateOnly(schedule.date);
        final start = DateUtils.dateOnly(dateRange.start);
        final end = DateUtils.dateOnly(dateRange.end);
        matchesDate =
            (sDate.isAtSameMomentAs(start) || sDate.isAfter(start)) &&
            (sDate.isAtSameMomentAs(end) || sDate.isBefore(end));
      }
      return matchesDoctor && matchesDate && schedule.isAvailable;
    }).toList();
  }

  @override
  Future<List<Booking>> getUserBookings(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _bookings.where((b) => b.userId == userId).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<Booking> createBooking(
    String userId,
    Schedule schedule,
    Doctor doctor,
  ) async {
    await Future.delayed(
      const Duration(milliseconds: 800),
    ); // Simulate processing

    // Optimistic check (should strict check in real backend)
    final index = _schedules.indexWhere((s) => s.id == schedule.id);
    if (index != -1 && _schedules[index].isAvailable) {
      // Update schedule availability
      _schedules[index] = Schedule(
        id: schedule.id,
        doctorId: schedule.doctorId,
        date: schedule.date,
        startTime: schedule.startTime,
        endTime: schedule.endTime,
        isAvailable: false,
      );

      final booking = Booking(
        id: const Uuid().v4(),
        userId: userId,
        doctorId: doctor.id,
        scheduleId: schedule.id,
        doctorName: doctor.name,
        specialization: doctor.specialization,
        date: schedule.date,
        time: '${schedule.startTime} - ${schedule.endTime}',
        status: BookingStatus.confirmed,
        createdAt: DateTime.now(),
      );

      _bookings.add(booking);
      return booking;
    } else {
      throw Exception('Schedule no longer available');
    }
  }

  @override
  Future<void> cancelBooking(String bookingId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _bookings.indexWhere((b) => b.id == bookingId);
    if (index != -1) {
      final booking = _bookings[index];
      _bookings[index] = booking.copyWith(status: BookingStatus.cancelled);

      // Restore schedule availability
      final scheduleIndex = _schedules.indexWhere(
        (s) => s.id == booking.scheduleId,
      );
      if (scheduleIndex != -1) {
        final s = _schedules[scheduleIndex];
        _schedules[scheduleIndex] = Schedule(
          id: s.id,
          doctorId: s.doctorId,
          date: s.date,
          startTime: s.startTime,
          endTime: s.endTime,
          isAvailable: true,
        );
      }
    }
  }

  @override
  Future<User> getCurrentUser() async {
    return _currentUser;
  }

  @override
  Future<User> updateUserProfile(User user) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = user;
    return _currentUser;
  }
}
