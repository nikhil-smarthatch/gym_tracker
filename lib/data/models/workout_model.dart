import 'package:hive/hive.dart';
import '../../domain/entities/workout_entity.dart';
import 'exercise_model.dart';

part 'workout_model.g.dart';

@HiveType(typeId: 2)
class WorkoutModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime date;

  @HiveField(2)
  final String name;

  @HiveField(3)
  final String? type;

  @HiveField(4)
  final String? notes;

  @HiveField(5)
  final List<String> exerciseIds;

  @HiveField(6)
  final DateTime createdAt;

  @HiveField(7)
  final DateTime updatedAt;

  WorkoutModel({
    required this.id,
    required this.date,
    required this.name,
    this.type,
    this.notes,
    required this.exerciseIds,
    required this.createdAt,
    required this.updatedAt,
  });

  factory WorkoutModel.fromEntity(
    WorkoutEntity entity, {
    required List<String> exerciseIds,
  }) {
    return WorkoutModel(
      id: entity.id,
      date: entity.date,
      name: entity.name,
      type: entity.type,
      notes: entity.notes,
      exerciseIds: exerciseIds,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  WorkoutEntity toEntity(List<ExerciseModel> exercises) {
    return WorkoutEntity(
      id: id,
      date: date,
      name: name,
      type: type,
      notes: notes,
      exercises: exercises.map((e) => e.toEntity()).toList(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  WorkoutModel copyWith({
    String? id,
    DateTime? date,
    String? name,
    String? type,
    String? notes,
    List<String>? exerciseIds,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return WorkoutModel(
      id: id ?? this.id,
      date: date ?? this.date,
      name: name ?? this.name,
      type: type ?? this.type,
      notes: notes ?? this.notes,
      exerciseIds: exerciseIds ?? this.exerciseIds,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
