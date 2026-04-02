import '../../core/errors/failures.dart';
import '../../domain/entities/workout_entity.dart';
import '../../domain/repositories/workout_repository.dart';

class GetAllWorkouts {
  final WorkoutRepository _repository;

  GetAllWorkouts(this._repository);

  Future<Result<List<WorkoutEntity>>> call() => _repository.getAllWorkouts();
}

class GetWorkoutById {
  final WorkoutRepository _repository;

  GetWorkoutById(this._repository);

  Future<Result<WorkoutEntity?>> call(String id) =>
      _repository.getWorkoutById(id);
}

class GetWorkoutsByDateRange {
  final WorkoutRepository _repository;

  GetWorkoutsByDateRange(this._repository);

  Future<Result<List<WorkoutEntity>>> call(DateTime start, DateTime end) =>
      _repository.getWorkoutsByDateRange(start, end);
}

class CreateWorkout {
  final WorkoutRepository _repository;

  CreateWorkout(this._repository);

  Future<Result<WorkoutEntity>> call(WorkoutEntity workout) =>
      _repository.createWorkout(workout);
}

class UpdateWorkout {
  final WorkoutRepository _repository;

  UpdateWorkout(this._repository);

  Future<Result<WorkoutEntity>> call(WorkoutEntity workout) =>
      _repository.updateWorkout(workout);
}

class DeleteWorkout {
  final WorkoutRepository _repository;

  DeleteWorkout(this._repository);

  Future<Result<void>> call(String id) => _repository.deleteWorkout(id);
}

class GetRecentWorkouts {
  final WorkoutRepository _repository;

  GetRecentWorkouts(this._repository);

  Future<Result<List<WorkoutEntity>>> call(int limit) =>
      _repository.getRecentWorkouts(limit);
}
