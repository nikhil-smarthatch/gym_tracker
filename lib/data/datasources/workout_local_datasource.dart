import 'package:hive/hive.dart';
import '../../core/errors/exceptions.dart';
import '../models/workout_model.dart';

abstract class WorkoutLocalDataSource {
  Future<List<WorkoutModel>> getAllWorkouts();
  Future<WorkoutModel?> getWorkoutById(String id);
  Future<List<WorkoutModel>> getWorkoutsByDateRange(DateTime start, DateTime end);
  Future<String> createWorkout(WorkoutModel workout);
  Future<void> updateWorkout(WorkoutModel workout);
  Future<void> deleteWorkout(String id);
  Future<List<WorkoutModel>> getRecentWorkouts(int limit);
}

class WorkoutLocalDataSourceImpl implements WorkoutLocalDataSource {
  final Box<WorkoutModel> _box;

  WorkoutLocalDataSourceImpl(this._box);

  @override
  Future<List<WorkoutModel>> getAllWorkouts() async {
    try {
      return _box.values.toList()
        ..sort((a, b) => b.date.compareTo(a.date));
    } catch (e) {
      throw CacheException('Failed to get workouts: $e');
    }
  }

  @override
  Future<WorkoutModel?> getWorkoutById(String id) async {
    try {
      return _box.values.firstWhere(
        (workout) => workout.id == id,
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<WorkoutModel>> getWorkoutsByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    try {
      return _box.values
          .where((workout) =>
              workout.date.isAfter(start.subtract(const Duration(days: 1))) &&
              workout.date.isBefore(end.add(const Duration(days: 1))))
          .toList()
        ..sort((a, b) => b.date.compareTo(a.date));
    } catch (e) {
      throw CacheException('Failed to get workouts by date range: $e');
    }
  }

  @override
  Future<String> createWorkout(WorkoutModel workout) async {
    try {
      await _box.put(workout.id, workout);
      return workout.id;
    } catch (e) {
      throw CacheException('Failed to create workout: $e');
    }
  }

  @override
  Future<void> updateWorkout(WorkoutModel workout) async {
    try {
      await _box.put(workout.id, workout);
    } catch (e) {
      throw CacheException('Failed to update workout: $e');
    }
  }

  @override
  Future<void> deleteWorkout(String id) async {
    try {
      await _box.delete(id);
    } catch (e) {
      throw CacheException('Failed to delete workout: $e');
    }
  }

  @override
  Future<List<WorkoutModel>> getRecentWorkouts(int limit) async {
    try {
      return _box.values.toList()
        ..sort((a, b) => b.date.compareTo(a.date))
        ..take(limit);
    } catch (e) {
      throw CacheException('Failed to get recent workouts: $e');
    }
  }
}
