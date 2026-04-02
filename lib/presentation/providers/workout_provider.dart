import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/entities.dart';
import '../../domain/usecases/usecases.dart';
import 'repository_providers.dart';

final workoutsNotifierProvider =
    StateNotifierProvider<WorkoutsNotifier, AsyncValue<List<WorkoutEntity>>>(
        (ref) {
  return WorkoutsNotifier(ref: ref);
});

final selectedWorkoutProvider = StateProvider<WorkoutEntity?>((ref) => null);

final workoutDatesProvider = Provider<List<DateTime>>((ref) {
  final workoutsAsync = ref.watch(workoutsNotifierProvider);
  return workoutsAsync.when(
    data: (workouts) => workouts.map((w) => w.date).toSet().toList(),
    loading: () => [],
    error: (_, __) => [],
  );
});

class WorkoutsNotifier extends StateNotifier<AsyncValue<List<WorkoutEntity>>> {
  final Ref _ref;

  WorkoutsNotifier({
    required Ref ref,
  })  : _ref = ref,
        super(const AsyncValue.loading()) {
    loadWorkouts();
  }

  Future<void> loadWorkouts() async {
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(workoutRepositoryProvider.future);
      final useCase = GetAllWorkouts(repository);
      final result = await useCase();
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (workouts) => state = AsyncValue.data(workouts),
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> loadRecentWorkouts(int limit) async {
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(workoutRepositoryProvider.future);
      final useCase = GetRecentWorkouts(repository);
      final result = await useCase(limit);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (workouts) => state = AsyncValue.data(workouts),
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> createWorkout(WorkoutEntity workout) async {
    final currentWorkouts = state.value ?? [];
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(workoutRepositoryProvider.future);
      final useCase = CreateWorkout(repository);
      final result = await useCase(workout);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (workout) => state = AsyncValue.data([workout, ...currentWorkouts]),
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> updateWorkout(WorkoutEntity workout) async {
    final currentWorkouts = state.value ?? [];
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(workoutRepositoryProvider.future);
      final useCase = UpdateWorkout(repository);
      final result = await useCase(workout);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (updated) {
          final updatedList = currentWorkouts.map((w) {
            return w.id == updated.id ? updated : w;
          }).toList();
          state = AsyncValue.data(updatedList);
        },
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> deleteWorkout(String id) async {
    final currentWorkouts = state.value ?? [];
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(workoutRepositoryProvider.future);
      final useCase = DeleteWorkout(repository);
      final result = await useCase(id);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (_) {
          final filtered = currentWorkouts.where((w) => w.id != id).toList();
          state = AsyncValue.data(filtered);
        },
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }
}
