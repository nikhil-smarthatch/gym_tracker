import 'package:fpdart/fpdart.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/workout_entity.dart';
import '../../domain/repositories/workout_repository.dart';
import '../datasources/exercise_local_datasource.dart';
import '../datasources/workout_local_datasource.dart';
import '../models/exercise_model.dart';
import '../models/workout_model.dart';

class WorkoutRepositoryImpl implements WorkoutRepository {
  final WorkoutLocalDataSource _workoutDataSource;
  final ExerciseLocalDataSource _exerciseDataSource;

  WorkoutRepositoryImpl(
    this._workoutDataSource,
    this._exerciseDataSource,
  );

  @override
  Future<Result<List<WorkoutEntity>>> getAllWorkouts() async {
    try {
      final workoutModels = await _workoutDataSource.getAllWorkouts();
      final workouts = await Future.wait(
        workoutModels.map((model) => _getWorkoutWithExercises(model)),
      );
      return Right(workouts);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<WorkoutEntity?>> getWorkoutById(String id) async {
    try {
      final workoutModel = await _workoutDataSource.getWorkoutById(id);
      if (workoutModel == null) return const Right(null);
      final workout = await _getWorkoutWithExercises(workoutModel);
      return Right(workout);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<WorkoutEntity>>> getWorkoutsByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    try {
      final workoutModels =
          await _workoutDataSource.getWorkoutsByDateRange(start, end);
      final workouts = await Future.wait(
        workoutModels.map((model) => _getWorkoutWithExercises(model)),
      );
      return Right(workouts);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<WorkoutEntity>> createWorkout(WorkoutEntity workout) async {
    try {
      final exerciseIds = <String>[];
      for (final exercise in workout.exercises) {
        final exerciseModel = ExerciseModel.fromEntity(exercise);
        await _exerciseDataSource.createExercise(exerciseModel);
        exerciseIds.add(exerciseModel.id);
      }

      final workoutModel = WorkoutModel.fromEntity(
        workout,
        exerciseIds: exerciseIds,
      );
      await _workoutDataSource.createWorkout(workoutModel);
      return Right(workout);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<WorkoutEntity>> updateWorkout(WorkoutEntity workout) async {
    try {
      await _exerciseDataSource.deleteExercisesByWorkoutId(workout.id);

      final exerciseIds = <String>[];
      for (final exercise in workout.exercises) {
        final exerciseModel = ExerciseModel.fromEntity(exercise);
        await _exerciseDataSource.createExercise(exerciseModel);
        exerciseIds.add(exerciseModel.id);
      }

      final workoutModel = WorkoutModel.fromEntity(
        workout.copyWith(updatedAt: DateTime.now()),
        exerciseIds: exerciseIds,
      );
      await _workoutDataSource.updateWorkout(workoutModel);
      return Right(workout);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> deleteWorkout(String id) async {
    try {
      await _exerciseDataSource.deleteExercisesByWorkoutId(id);
      await _workoutDataSource.deleteWorkout(id);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<WorkoutEntity>>> getRecentWorkouts(int limit) async {
    try {
      final workoutModels = await _workoutDataSource.getRecentWorkouts(limit);
      final workouts = await Future.wait(
        workoutModels.map((model) => _getWorkoutWithExercises(model)),
      );
      return Right(workouts.take(limit).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  Future<WorkoutEntity> _getWorkoutWithExercises(WorkoutModel model) async {
    final exercises = await _exerciseDataSource.getExercisesByWorkoutId(model.id);
    return model.toEntity(exercises);
  }
}
