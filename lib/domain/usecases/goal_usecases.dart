import '../../core/errors/failures.dart';
import '../../domain/entities/goal_entity.dart';
import '../../domain/repositories/goal_repository.dart';

class GetAllGoals {
  final GoalRepository _repository;

  GetAllGoals(this._repository);

  Future<Result<List<GoalEntity>>> call() => _repository.getAllGoals();
}

class GetGoalsByStatus {
  final GoalRepository _repository;

  GetGoalsByStatus(this._repository);

  Future<Result<List<GoalEntity>>> call(GoalStatus status) =>
      _repository.getGoalsByStatus(status);
}

class GetGoalById {
  final GoalRepository _repository;

  GetGoalById(this._repository);

  Future<Result<GoalEntity?>> call(String id) => _repository.getGoalById(id);
}

class CreateGoal {
  final GoalRepository _repository;

  CreateGoal(this._repository);

  Future<Result<GoalEntity>> call(GoalEntity goal) =>
      _repository.createGoal(goal);
}

class UpdateGoal {
  final GoalRepository _repository;

  UpdateGoal(this._repository);

  Future<Result<GoalEntity>> call(GoalEntity goal) =>
      _repository.updateGoal(goal);
}

class DeleteGoal {
  final GoalRepository _repository;

  DeleteGoal(this._repository);

  Future<Result<void>> call(String id) => _repository.deleteGoal(id);
}

class CompleteGoal {
  final GoalRepository _repository;

  CompleteGoal(this._repository);

  Future<Result<GoalEntity>> call(GoalEntity goal) =>
      _repository.updateGoal(goal.copyWith(status: GoalStatus.completed));
}
