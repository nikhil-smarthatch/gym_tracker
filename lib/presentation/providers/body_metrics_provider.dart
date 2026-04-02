import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/entities.dart';
import '../../domain/usecases/usecases.dart';
import 'repository_providers.dart';

final bodyMetricsNotifierProvider =
    StateNotifierProvider<BodyMetricsNotifier, AsyncValue<List<BodyMetricsEntity>>>(
        (ref) {
  return BodyMetricsNotifier(ref: ref);
});

final latestMetricsProvider = Provider<BodyMetricsEntity?>((ref) {
  final metricsAsync = ref.watch(bodyMetricsNotifierProvider);
  return metricsAsync.when(
    data: (metrics) => metrics.isNotEmpty ? metrics.first : null,
    loading: () => null,
    error: (_, __) => null,
  );
});

final weightHistoryProvider = Provider<List<MapEntry<DateTime, double>>>((ref) {
  final metricsAsync = ref.watch(bodyMetricsNotifierProvider);
  return metricsAsync.when(
    data: (metrics) {
      return metrics
          .where((m) => m.weight != null)
          .map((m) => MapEntry(m.date, m.weight!))
          .toList()
        ..sort((a, b) => a.key.compareTo(b.key));
    },
    loading: () => [],
    error: (_, __) => [],
  );
});

class BodyMetricsNotifier
    extends StateNotifier<AsyncValue<List<BodyMetricsEntity>>> {
  final Ref _ref;

  BodyMetricsNotifier({
    required Ref ref,
  })  : _ref = ref,
        super(const AsyncValue.loading()) {
    loadMetrics();
  }

  Future<void> loadMetrics() async {
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(bodyMetricsRepositoryProvider.future);
      final useCase = GetAllMetrics(repository);
      final result = await useCase();
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (metrics) => state = AsyncValue.data(metrics),
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<BodyMetricsEntity?> getLatestMetrics() async {
    try {
      final repository = await _ref.read(bodyMetricsRepositoryProvider.future);
      final useCase = GetLatestMetrics(repository);
      final result = await useCase();
      return result.fold(
        (failure) => null,
        (metrics) => metrics,
      );
    } catch (e) {
      return null;
    }
  }

  Future<void> createMetrics(BodyMetricsEntity metrics) async {
    final currentMetrics = state.value ?? [];
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(bodyMetricsRepositoryProvider.future);
      final useCase = CreateMetrics(repository);
      final result = await useCase(metrics);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (newMetrics) => state = AsyncValue.data([newMetrics, ...currentMetrics]),
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> updateMetrics(BodyMetricsEntity metrics) async {
    final currentMetrics = state.value ?? [];
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(bodyMetricsRepositoryProvider.future);
      final useCase = UpdateMetrics(repository);
      final result = await useCase(metrics);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (updated) {
          final updatedList = currentMetrics.map((m) {
            return m.id == updated.id ? updated : m;
          }).toList();
          state = AsyncValue.data(updatedList);
        },
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> deleteMetrics(String id) async {
    final currentMetrics = state.value ?? [];
    state = const AsyncValue.loading();
    try {
      final repository = await _ref.read(bodyMetricsRepositoryProvider.future);
      final useCase = DeleteMetrics(repository);
      final result = await useCase(id);
      result.fold(
        (failure) => state = AsyncValue.error(failure.message, StackTrace.current),
        (_) {
          final filtered = currentMetrics.where((m) => m.id != id).toList();
          state = AsyncValue.data(filtered);
        },
      );
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }
}
