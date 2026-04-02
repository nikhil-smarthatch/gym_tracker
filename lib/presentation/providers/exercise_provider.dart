import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/entities.dart';
import '../../domain/usecases/usecases.dart';
import '../../core/utils/analytics_engine.dart';
import 'repository_providers.dart';
import 'workout_provider.dart';

final exercisesNotifierProvider =
    StateNotifierProvider<ExercisesNotifier, AsyncValue<List<ExerciseEntity>>>(
        (ref) {
  return ExercisesNotifier(ref: ref);
});

final exerciseProgressProvider = Provider<List<ExerciseProgress>>((ref) {
  final workoutsAsync = ref.watch(workoutsNotifierProvider);

  return workoutsAsync.when(
    data: (workouts) {
      final allExercises = workouts.expand((w) => w.exercises).toList();
      final exerciseNames = allExercises.map((e) => e.name).toSet().toList();

      return exerciseNames.map((name) {
        final exercises = allExercises
            .where((e) => e.name.toLowerCase() == name.toLowerCase())
            .toList();
        return AnalyticsEngine.analyzeExerciseProgress(name, exercises);
      }).toList();
    },
    loading: () => [],
    error: (_, __) => [],
  );
});

final personalRecordsProvider = Provider<List<PersonalRecord>>((ref) {
  final workoutsAsync = ref.watch(workoutsNotifierProvider);

  return workoutsAsync.when(
    data: (workouts) {
      final allExercises = workouts.expand((w) => w.exercises).toList();
      return AnalyticsEngine.findPersonalRecords(allExercises);
    },
    loading: () => [],
    error: (_, __) => [],
  );
});

final weeklySummaryProvider = Provider.family<WeeklySummary, DateTime>((ref, weekStart) {
  final workoutsAsync = ref.watch(workoutsNotifierProvider);

  return workoutsAsync.when(
    data: (workouts) {
      return AnalyticsEngine.generateWeeklySummary(weekStart, workouts);
    },
    loading: () => WeeklySummary(
      weekStart: weekStart,
      weekEnd: weekStart.add(const Duration(days: 6)),
      workoutCount: 0,
      totalSets: 0,
      totalVolume: 0,
      totalExercises: 0,
      averageWorkoutDuration: 0,
      exercisedMuscleGroups: [],
    ),
    error: (_, __) => WeeklySummary(
      weekStart: weekStart,
      weekEnd: weekStart.add(const Duration(days: 6)),
      workoutCount: 0,
      totalSets: 0,
      totalVolume: 0,
      totalExercises: 0,
      averageWorkoutDuration: 0,
      exercisedMuscleGroups: [],
    ),
  );
});

class ExercisesNotifier extends StateNotifier<AsyncValue<List<ExerciseEntity>>> {
  final Ref _ref;

  ExercisesNotifier({
    required Ref ref,
  })  : _ref = ref,
        super(const AsyncValue.data([]));

  Future<List<String>> getAllExerciseNames() async {
    try {
      final repository = await _ref.read(exerciseRepositoryProvider.future);
      final useCase = GetAllExerciseNames(repository);
      final result = await useCase();
      return result.fold(
        (failure) => [],
        (names) => names,
      );
    } catch (e) {
      return [];
    }
  }

  Future<List<ExerciseEntity>> getExercisesByName(String name) async {
    try {
      final repository = await _ref.read(exerciseRepositoryProvider.future);
      final useCase = GetExercisesByName(repository);
      final result = await useCase(name);
      return result.fold(
        (failure) => [],
        (exercises) => exercises,
      );
    } catch (e) {
      return [];
    }
  }
}
