import 'package:hive/hive.dart';
import '../../domain/entities/body_metrics_entity.dart';

part 'body_metrics_model.g.dart';

@HiveType(typeId: 3)
class BodyMetricsModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime date;

  @HiveField(2)
  final double? weight;

  @HiveField(3)
  final double? chest;

  @HiveField(4)
  final double? waist;

  @HiveField(5)
  final double? arms;

  @HiveField(6)
  final double? legs;

  @HiveField(7)
  final double? shoulders;

  @HiveField(8)
  final String? notes;

  @HiveField(9)
  final DateTime createdAt;

  BodyMetricsModel({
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

  factory BodyMetricsModel.fromEntity(BodyMetricsEntity entity) {
    return BodyMetricsModel(
      id: entity.id,
      date: entity.date,
      weight: entity.weight,
      chest: entity.chest,
      waist: entity.waist,
      arms: entity.arms,
      legs: entity.legs,
      shoulders: entity.shoulders,
      notes: entity.notes,
      createdAt: entity.createdAt,
    );
  }

  BodyMetricsEntity toEntity() {
    return BodyMetricsEntity(
      id: id,
      date: date,
      weight: weight,
      chest: chest,
      waist: waist,
      arms: arms,
      legs: legs,
      shoulders: shoulders,
      notes: notes,
      createdAt: createdAt,
    );
  }

  BodyMetricsModel copyWith({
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
    return BodyMetricsModel(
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
}
