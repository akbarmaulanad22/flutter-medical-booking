import 'package:equatable/equatable.dart';

enum BookingStatus { confirmed, cancelled, completed }

class Booking extends Equatable {
  final String id;
  final String userId;
  final String doctorId;
  final String scheduleId;
  final String doctorName;
  final String specialization;
  final DateTime date;
  final String time;
  final BookingStatus status;
  final DateTime createdAt;

  const Booking({
    required this.id,
    required this.userId,
    required this.doctorId,
    required this.scheduleId,
    required this.doctorName,
    required this.specialization,
    required this.date,
    required this.time,
    required this.status,
    required this.createdAt,
  });

  Booking copyWith({BookingStatus? status}) {
    return Booking(
      id: id,
      userId: userId,
      doctorId: doctorId,
      scheduleId: scheduleId,
      doctorName: doctorName,
      specialization: specialization,
      date: date,
      time: time,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    doctorId,
    scheduleId,
    doctorName,
    specialization,
    date,
    time,
    status,
    createdAt,
  ];
}
