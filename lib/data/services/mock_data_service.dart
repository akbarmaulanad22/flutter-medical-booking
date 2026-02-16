import 'package:uuid/uuid.dart';
import '../models/doctor.dart';
import '../models/schedule.dart';
import '../models/user.dart';

class MockDataService {
  final _uuid = const Uuid();

  // Mock User
  User get currentUser => const User(
    id: 'user_1',
    name: 'John Doe',
    email: 'john.doe@example.com',
    phoneNumber: '+1234567890',
    profileImageUrl: 'https://i.pravatar.cc/150?u=user_1',
  );

  // Mock Doctors
  List<Doctor> get doctors => [
    const Doctor(
      id: 'doc_1',
      name: 'Dr. Sarah Smith',
      specialization: 'Cardiologist',
      imageUrl: 'https://i.pravatar.cc/150?u=doc_1',
      rating: 4.8,
      reviewCount: 120,
      about: 'Experienced Cardiologist with over 10 years of practice.',
    ),
    const Doctor(
      id: 'doc_2',
      name: 'Dr. James Wilson',
      specialization: 'Dentist',
      imageUrl: 'https://i.pravatar.cc/150?u=doc_2',
      rating: 4.9,
      reviewCount: 85,
      about: 'Specialist in cosmetic dentistry and oral surgery.',
    ),
    const Doctor(
      id: 'doc_3',
      name: 'Dr. Emily Chen',
      specialization: 'Pediatrician',
      imageUrl: 'https://i.pravatar.cc/150?u=doc_3',
      rating: 4.7,
      reviewCount: 200,
      about: 'Compassionate pediatrician dedicated to child health.',
    ),
    const Doctor(
      id: 'doc_4',
      name: 'Dr. Michael Brown',
      specialization: 'Neurologist',
      imageUrl: 'https://i.pravatar.cc/150?u=doc_4',
      rating: 4.6,
      reviewCount: 95,
      about: 'Expert in treating neurological disorders.',
    ),
    const Doctor(
      id: 'doc_5',
      name: 'Dr. Lisa Davis',
      specialization: 'Dermatologist',
      imageUrl: 'https://i.pravatar.cc/150?u=doc_5',
      rating: 4.9,
      reviewCount: 150,
      about: 'Specializing in skin care and cosmetic procedures.',
    ),
  ];

  // Generate Mock Schedules
  List<Schedule> generateSchedules() {
    final List<Schedule> schedules = [];
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    for (var i = 0; i < 7; i++) {
      final date = today.add(Duration(days: i));
      for (var doctor in doctors) {
        // Morning slots
        schedules.add(
          Schedule(
            id: _uuid.v4(),
            doctorId: doctor.id,
            date: date,
            startTime: '09:00',
            endTime: '10:00',
            isAvailable: true,
          ),
        );
        schedules.add(
          Schedule(
            id: _uuid.v4(),
            doctorId: doctor.id,
            date: date,
            startTime: '10:00',
            endTime: '11:00',
            isAvailable: true,
          ),
        );
        schedules.add(
          Schedule(
            id: _uuid.v4(),
            doctorId: doctor.id,
            date: date,
            startTime: '11:00',
            endTime: '12:00',
            isAvailable: true,
          ),
        );

        // Afternoon slots
        schedules.add(
          Schedule(
            id: _uuid.v4(),
            doctorId: doctor.id,
            date: date,
            startTime: '14:00',
            endTime: '15:00',
            isAvailable: true,
          ),
        );
        schedules.add(
          Schedule(
            id: _uuid.v4(),
            doctorId: doctor.id,
            date: date,
            startTime: '15:00',
            endTime: '16:00',
            isAvailable: true,
          ),
        );
      }
    }
    return schedules;
  }
}
