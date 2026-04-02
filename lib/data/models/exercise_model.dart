import 'package:hive/hive.dart';
import '../../domain/entities/exercise_entity.dart';

part 'exercise_model.g.dart';

@HiveType(typeId: 1)
class ExerciseModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String workoutId;

  @HiveField(2)
  final String name;

  @HiveField(3)
  final int sets;

  @HiveField(4)
  final int reps;

  @HiveField(5)
  final double weight;

  @HiveField(6)
  final int? restTime;

  @HiveField(7)
  final String? notes;

  @HiveField(8)
  final DateTime createdAt;

  ExerciseModel({
    required this.id,
    required this.workoutId,
    required this.name,
    required this.sets,
    required this.reps,
    required this.weight,
    this.restTime,
    this.notes,
    required this.createdAt,
  });

  factory ExerciseModel.fromEntity(ExerciseEntity entity) {
    return ExerciseModel(
      id: entity.id,
      workoutId: entity.workoutId,
      name: entity.name,
      sets: entity.sets,
      reps: entity.reps,
      weight: entity.weight,
      restTime: entity.restTime,
      notes: entity.notes,
      createdAt: entity.createdAt,
    );
  }

  ExerciseEntity toEntity() {
    return ExerciseEntity(
      id: id,
      workoutId: workoutId,
      name: name,
      sets: sets,
      reps: reps,
      weight: weight,
      restTime: restTime,
      notes: notes,
      createdAt: createdAt,
    );
  }

  ExerciseModel copyWith({
    String? id,
    String? workoutId,
    String? name,
    int? sets,
    int? reps,
    double? weight,
    int? restTime,
    String? notes,
    DateTime? createdAt,
  }) {
    return ExerciseModel(
      id: id ?? this.id,
      workoutId: workoutId ?? this.workoutId,
      name: name ?? this.name,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
      weight: weight ?? this.weight,
      restTime: restTime ?? this.restTime,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
