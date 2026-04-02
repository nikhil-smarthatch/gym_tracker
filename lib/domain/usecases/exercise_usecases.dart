import '../../core/errors/failures.dart';
import '../../domain/entities/exercise_entity.dart';
import '../../domain/repositories/exercise_repository.dart';

class GetExercisesByWorkoutId {
  final ExerciseRepository _repository;

  GetExercisesByWorkoutId(this._repository);

  Future<Result<List<ExerciseEntity>>> call(String workoutId) =>
      _repository.getExercisesByWorkoutId(workoutId);
}

class GetExercisesByName {
  final ExerciseRepository _repository;

  GetExercisesByName(this._repository);

  Future<Result<List<ExerciseEntity>>> call(String name) =>
      _repository.getExercisesByName(name);
}

class GetAllExerciseNames {
  final ExerciseRepository _repository;

  GetAllExerciseNames(this._repository);

  Future<Result<List<String>>> call() => _repository.getAllExerciseNames();
}

class CreateExercise {
  final ExerciseRepository _repository;

  CreateExercise(this._repository);

  Future<Result<ExerciseEntity>> call(ExerciseEntity exercise) =>
      _repository.createExercise(exercise);
}

class UpdateExercise {
  final ExerciseRepository _repository;

  UpdateExercise(this._repository);

  Future<Result<ExerciseEntity>> call(ExerciseEntity exercise) =>
      _repository.updateExercise(exercise);
}

class DeleteExercise {
  final ExerciseRepository _repository;

  DeleteExercise(this._repository);

  Future<Result<void>> call(String id) => _repository.deleteExercise(id);
}
