import 'package:equatable/equatable.dart';

class Schedule extends Equatable {
  final String id;
  final String doctorId;
  final DateTime date; // Date only
  final String startTime; // "09:00"
  final String endTime; // "10:00"
  final bool isAvailable;

  const Schedule({
    required this.id,
    required this.doctorId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.isAvailable,
  });

  DateTime get startDateTime {
    final timeParts = startTime.split(':');
    return DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(timeParts[0]),
      int.parse(timeParts[1]),
    );
  }

  @override
  List<Object?> get props => [
    id,
    doctorId,
    date,
    startTime,
    endTime,
    isAvailable,
  ];
}
