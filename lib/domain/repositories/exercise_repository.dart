import '../../core/errors/failures.dart';
import '../../domain/entities/exercise_entity.dart';

abstract class ExerciseRepository {
  Future<Result<List<ExerciseEntity>>> getExercisesByWorkoutId(String workoutId);
  Future<Result<List<ExerciseEntity>>> getExercisesByName(String name);
  Future<Result<List<String>>> getAllExerciseNames();
  Future<Result<ExerciseEntity>> createExercise(ExerciseEntity exercise);
  Future<Result<ExerciseEntity>> updateExercise(ExerciseEntity exercise);
  Future<Result<void>> deleteExercise(String id);
  Future<Result<void>> deleteExercisesByWorkoutId(String workoutId);
}
