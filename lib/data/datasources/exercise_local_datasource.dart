import 'package:hive/hive.dart';
import '../../core/errors/exceptions.dart';
import '../models/exercise_model.dart';

abstract class ExerciseLocalDataSource {
  Future<List<ExerciseModel>> getExercisesByWorkoutId(String workoutId);
  Future<List<ExerciseModel>> getExercisesByName(String name);
  Future<List<String>> getAllExerciseNames();
  Future<String> createExercise(ExerciseModel exercise);
  Future<void> updateExercise(ExerciseModel exercise);
  Future<void> deleteExercise(String id);
  Future<void> deleteExercisesByWorkoutId(String workoutId);
}

class ExerciseLocalDataSourceImpl implements ExerciseLocalDataSource {
  final Box<ExerciseModel> _box;

  ExerciseLocalDataSourceImpl(this._box);

  @override
  Future<List<ExerciseModel>> getExercisesByWorkoutId(String workoutId) async {
    try {
      return _box.values
          .where((exercise) => exercise.workoutId == workoutId)
          .toList();
    } catch (e) {
      throw CacheException('Failed to get exercises: $e');
    }
  }

  @override
  Future<List<ExerciseModel>> getExercisesByName(String name) async {
    try {
      return _box.values
          .where((exercise) =>
              exercise.name.toLowerCase() == name.toLowerCase())
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (e) {
      throw CacheException('Failed to get exercises by name: $e');
    }
  }

  @override
  Future<List<String>> getAllExerciseNames() async {
    try {
      final names = _box.values.map((e) => e.name).toSet().toList();
      names.sort();
      return names;
    } catch (e) {
      throw CacheException('Failed to get exercise names: $e');
    }
  }

  @override
  Future<String> createExercise(ExerciseModel exercise) async {
    try {
      await _box.put(exercise.id, exercise);
      return exercise.id;
    } catch (e) {
      throw CacheException('Failed to create exercise: $e');
    }
  }

  @override
  Future<void> updateExercise(ExerciseModel exercise) async {
    try {
      await _box.put(exercise.id, exercise);
    } catch (e) {
      throw CacheException('Failed to update exercise: $e');
    }
  }

  @override
  Future<void> deleteExercise(String id) async {
    try {
      await _box.delete(id);
    } catch (e) {
      throw CacheException('Failed to delete exercise: $e');
    }
  }

  @override
  Future<void> deleteExercisesByWorkoutId(String workoutId) async {
    try {
      final exercisesToDelete = _box.values
          .where((exercise) => exercise.workoutId == workoutId)
          .map((e) => e.id)
          .toList();
      await _box.deleteAll(exercisesToDelete);
    } catch (e) {
      throw CacheException('Failed to delete exercises: $e');
    }
  }
}
