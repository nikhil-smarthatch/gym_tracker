import 'package:equatable/equatable.dart';

class ExerciseEntity extends Equatable {
  final String id;
  final String workoutId;
  final String name;
  final int sets;
  final int reps;
  final double weight;
  final int? restTime;
  final String? notes;
  final DateTime createdAt;

  const ExerciseEntity({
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

  double get volume => sets * reps * weight;

  double get estimatedOneRepMax => weight * (1 + reps / 30);

  ExerciseEntity copyWith({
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
    return ExerciseEntity(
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

  @override
  List<Object?> get props =>
      [id, workoutId, name, sets, reps, weight, restTime, notes, createdAt];
}
