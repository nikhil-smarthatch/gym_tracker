import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/entities.dart';
import '../../domain/usecases/usecases.dart';
import 'repository_providers.dart';

final goalsNotifierProvider =
    StateNotifierProvider<GoalsNotifier, AsyncValue<List<GoalEntity>>>((ref) {
  return GoalsNotifier(ref: ref);
});

final activeGoalsProvider = Provider<List<GoalEntity>>((ref) {
  final goalsAsync = ref.watch(goalsNotifierProvider);
  return goalsAsync.when(
    data: (goals) => goals.where((g) => g.status == GoalStatus.active).toList(),
    loading: () => [],
    error: (_, __) => [],
  );
});

final completedGoalsProvider = Provider<List<GoalEntity>>((ref) {
  final goalsAsync = ref.watch(goalsNotifierProvider);
  return goalsAsync.when(
    data: (goals) =>
        goals.where((g) => g.status == GoalStatus.completed).toList(),
    loading: () => [],
    error: (_, __) => [],
  );
});

class GoalsNotifier extends StateNotifier<AsyncValue<List<GoalEntity>>> {
  final Ref _ref;

  GoalsNotifier({
    required Ref ref,
  })  : _ref = ref,
        super(const AsyncValue.loading()) {
    loadGoals();
  }

  Future<void> loadGoals() async {
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(goalRepositoryProvider.future);
      final useCase = GetAllGoals(repository);
      final result = await useCase();
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (goals) => state = AsyncValue.data(goals),
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> createGoal(GoalEntity goal) async {
    final currentGoals = state.value ?? [];
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(goalRepositoryProvider.future);
      final useCase = CreateGoal(repository);
      final result = await useCase(goal);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (newGoal) => state = AsyncValue.data([newGoal, ...currentGoals]),
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> updateGoal(GoalEntity goal) async {
    final currentGoals = state.value ?? [];
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(goalRepositoryProvider.future);
      final useCase = UpdateGoal(repository);
      final result = await useCase(goal);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (updated) {
          final updatedList = currentGoals.map((g) {
            return g.id == updated.id ? updated : g;
          }).toList();
          state = AsyncValue.data(updatedList);
        },
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> deleteGoal(String id) async {
    final currentGoals = state.value ?? [];
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(goalRepositoryProvider.future);
      final useCase = DeleteGoal(repository);
      final result = await useCase(id);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (_) {
          final filtered = currentGoals.where((g) => g.id != id).toList();
          state = AsyncValue.data(filtered);
        },
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> completeGoal(GoalEntity goal) async {
    final currentGoals = state.value ?? [];
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(goalRepositoryProvider.future);
      final useCase = CompleteGoal(repository);
      final result = await useCase(goal);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (updated) {
          final updatedList = currentGoals.map((g) {
            return g.id == updated.id ? updated : g;
          }).toList();
          state = AsyncValue.data(updatedList);
        },
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }
}
