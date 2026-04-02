import 'package:equatable/equatable.dart';
import 'exercise_entity.dart';

class WorkoutEntity extends Equatable {
  final String id;
  final DateTime date;
  final String name;
  final String? type;
  final String? notes;
  final List<ExerciseEntity> exercises;
  final DateTime createdAt;
  final DateTime updatedAt;

  const WorkoutEntity({
    required this.id,
    required this.date,
    required this.name,
    this.type,
    this.notes,
    required this.exercises,
    required this.createdAt,
    required this.updatedAt,
  });

  double get totalVolume =>
      exercises.fold(0, (sum, exercise) => sum + exercise.volume);

  int get totalSets =>
      exercises.fold(0, (sum, exercise) => sum + exercise.sets);

  int get totalExercises => exercises.length;

  Duration get duration {
    int totalSeconds = 0;
    for (final exercise in exercises) {
      if (exercise.restTime != null) {
        totalSeconds += exercise.sets * exercise.restTime!;
      }
      totalSeconds += exercise.sets * 60;
    }
    return Duration(seconds: totalSeconds);
  }

  WorkoutEntity copyWith({
    String? id,
    DateTime? date,
    String? name,
    String? type,
    String? notes,
    List<ExerciseEntity>? exercises,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return WorkoutEntity(
      id: id ?? this.id,
      date: date ?? this.date,
      name: name ?? this.name,
      type: type ?? this.type,
      notes: notes ?? this.notes,
      exercises: exercises ?? this.exercises,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props =>
      [id, date, name, type, notes, exercises, createdAt, updatedAt];
}
