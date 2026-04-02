import '../../core/errors/failures.dart';
import '../../domain/entities/workout_entity.dart';

abstract class WorkoutRepository {
  Future<Result<List<WorkoutEntity>>> getAllWorkouts();
  Future<Result<WorkoutEntity?>> getWorkoutById(String id);
  Future<Result<List<WorkoutEntity>>> getWorkoutsByDateRange(
    DateTime start,
    DateTime end,
  );
  Future<Result<WorkoutEntity>> createWorkout(WorkoutEntity workout);
  Future<Result<WorkoutEntity>> updateWorkout(WorkoutEntity workout);
  Future<Result<void>> deleteWorkout(String id);
  Future<Result<List<WorkoutEntity>>> getRecentWorkouts(int limit);
}
