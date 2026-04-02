import 'package:fpdart/fpdart.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/goal_entity.dart';
import '../../domain/repositories/goal_repository.dart';
import '../datasources/goal_local_datasource.dart';
import '../models/goal_model.dart';

class GoalRepositoryImpl implements GoalRepository {
  final GoalLocalDataSource _dataSource;

  GoalRepositoryImpl(this._dataSource);

  @override
  Future<Result<List<GoalEntity>>> getAllGoals() async {
    try {
      final models = await _dataSource.getAllGoals();
      return Right(models.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<GoalEntity>>> getGoalsByStatus(GoalStatus status) async {
    try {
      final models = await _dataSource.getGoalsByStatus(
        GoalStatus.values.indexOf(status),
      );
      return Right(models.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<GoalEntity?>> getGoalById(String id) async {
    try {
      final model = await _dataSource.getGoalById(id);
      return Right(model?.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<GoalEntity>> createGoal(GoalEntity goal) async {
    try {
      final model = GoalModel.fromEntity(goal);
      await _dataSource.createGoal(model);
      return Right(goal);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<GoalEntity>> updateGoal(GoalEntity goal) async {
    try {
      final model = GoalModel.fromEntity(
        goal.copyWith(updatedAt: DateTime.now()),
      );
      await _dataSource.updateGoal(model);
      return Right(goal);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> deleteGoal(String id) async {
    try {
      await _dataSource.deleteGoal(id);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
