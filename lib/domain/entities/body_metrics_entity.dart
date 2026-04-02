import 'package:equatable/equatable.dart';

class BodyMetricsEntity extends Equatable {
  final String id;
  final DateTime date;
  final double? weight;
  final double? chest;
  final double? waist;
  final double? arms;
  final double? legs;
  final double? shoulders;
  final String? notes;
  final DateTime createdAt;

  const BodyMetricsEntity({
    required this.id,
    required this.date,
    this.weight,
    this.chest,
    this.waist,
    this.arms,
    this.legs,
    this.shoulders,
    this.notes,
    required this.createdAt,
  });

  Map<String, double?> get allMeasurements => {
        'Weight': weight,
        'Chest': chest,
        'Waist': waist,
        'Arms': arms,
        'Legs': legs,
        'Shoulders': shoulders,
      };

  BodyMetricsEntity copyWith({
    String? id,
    DateTime? date,
    double? weight,
    double? chest,
    double? waist,
    double? arms,
    double? legs,
    double? shoulders,
    String? notes,
    DateTime? createdAt,
  }) {
    return BodyMetricsEntity(
      id: id ?? this.id,
      date: date ?? this.date,
      weight: weight ?? this.weight,
      chest: chest ?? this.chest,
      waist: waist ?? this.waist,
      arms: arms ?? this.arms,
      legs: legs ?? this.legs,
      shoulders: shoulders ?? this.shoulders,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        date,
        weight,
        chest,
        waist,
        arms,
        legs,
        shoulders,
        notes,
        createdAt,
      ];
}
