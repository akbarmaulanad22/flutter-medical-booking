import '../models/doctor.dart';
import '../models/schedule.dart';
import '../models/booking.dart';
import '../models/user.dart';
import 'package:flutter/material.dart';

abstract class HospitalRepository {
  Future<List<Doctor>> getDoctors();
  Future<List<Schedule>> getSchedules({
    String? doctorId,
    DateTimeRange? dateRange,
  });
  Future<List<Booking>> getUserBookings(String userId);
  Future<Booking> createBooking(
    String userId,
    Schedule schedule,
    Doctor doctor,
  );
  Future<void> cancelBooking(String bookingId);
  Future<User> getCurrentUser();
  Future<User> updateUserProfile(User user);
}
