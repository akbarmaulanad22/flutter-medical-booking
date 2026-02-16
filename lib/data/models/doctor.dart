import 'package:equatable/equatable.dart';

class Doctor extends Equatable {
  final String id;
  final String name;
  final String specialization;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final String about;

  const Doctor({
    required this.id,
    required this.name,
    required this.specialization,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.about,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    specialization,
    imageUrl,
    rating,
    reviewCount,
    about,
  ];
}
