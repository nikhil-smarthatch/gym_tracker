import 'package:fpdart/fpdart.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/exercise_entity.dart';
import '../../domain/repositories/exercise_repository.dart';
import '../datasources/exercise_local_datasource.dart';
import '../models/exercise_model.dart';

class ExerciseRepositoryImpl implements ExerciseRepository {
  final ExerciseLocalDataSource _dataSource;

  ExerciseRepositoryImpl(this._dataSource);

  @override
  Future<Result<List<ExerciseEntity>>> getExercisesByWorkoutId(
    String workoutId,
  ) async {
    try {
      final models = await _dataSource.getExercisesByWorkoutId(workoutId);
      return Right(models.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<ExerciseEntity>>> getExercisesByName(String name) async {
    try {
      final models = await _dataSource.getExercisesByName(name);
      return Right(models.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<String>>> getAllExerciseNames() async {
    try {
      final names = await _dataSource.getAllExerciseNames();
      if (names.isEmpty) {
        return Right(AppConstants.defaultExercises);
      }
      return Right(names);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<ExerciseEntity>> createExercise(ExerciseEntity exercise) async {
    try {
      final model = ExerciseModel.fromEntity(exercise);
      await _dataSource.createExercise(model);
      return Right(exercise);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<ExerciseEntity>> updateExercise(ExerciseEntity exercise) async {
    try {
      final model = ExerciseModel.fromEntity(exercise);
      await _dataSource.updateExercise(model);
      return Right(exercise);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> deleteExercise(String id) async {
    try {
      await _dataSource.deleteExercise(id);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> deleteExercisesByWorkoutId(String workoutId) async {
    try {
      await _dataSource.deleteExercisesByWorkoutId(workoutId);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
