import '../../core/errors/failures.dart';
import '../../domain/entities/goal_entity.dart';

abstract class GoalRepository {
  Future<Result<List<GoalEntity>>> getAllGoals();
  Future<Result<List<GoalEntity>>> getGoalsByStatus(GoalStatus status);
  Future<Result<GoalEntity?>> getGoalById(String id);
  Future<Result<GoalEntity>> createGoal(GoalEntity goal);
  Future<Result<GoalEntity>> updateGoal(GoalEntity goal);
  Future<Result<void>> deleteGoal(String id);
}
