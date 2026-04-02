import 'package:hive/hive.dart';
import '../../core/errors/exceptions.dart';
import '../models/body_metrics_model.dart';

abstract class BodyMetricsLocalDataSource {
  Future<List<BodyMetricsModel>> getAllMetrics();
  Future<BodyMetricsModel?> getLatestMetrics();
  Future<BodyMetricsModel?> getMetricsById(String id);
  Future<List<BodyMetricsModel>> getMetricsByDateRange(
    DateTime start,
    DateTime end,
  );
  Future<String> createMetrics(BodyMetricsModel metrics);
  Future<void> updateMetrics(BodyMetricsModel metrics);
  Future<void> deleteMetrics(String id);
}

class BodyMetricsLocalDataSourceImpl implements BodyMetricsLocalDataSource {
  final Box<BodyMetricsModel> _box;

  BodyMetricsLocalDataSourceImpl(this._box);

  @override
  Future<List<BodyMetricsModel>> getAllMetrics() async {
    try {
      return _box.values.toList()
        ..sort((a, b) => b.date.compareTo(a.date));
    } catch (e) {
      throw CacheException('Failed to get metrics: $e');
    }
  }

  @override
  Future<BodyMetricsModel?> getLatestMetrics() async {
    try {
      if (_box.isEmpty) return null;
      return _box.values.reduce((a, b) => a.date.isAfter(b.date) ? a : b);
    } catch (e) {
      throw CacheException('Failed to get latest metrics: $e');
    }
  }

  @override
  Future<BodyMetricsModel?> getMetricsById(String id) async {
    try {
      return _box.get(id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<BodyMetricsModel>> getMetricsByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    try {
      return _box.values
          .where((metric) =>
              metric.date.isAfter(start.subtract(const Duration(days: 1))) &&
              metric.date.isBefore(end.add(const Duration(days: 1))))
          .toList()
        ..sort((a, b) => b.date.compareTo(a.date));
    } catch (e) {
      throw CacheException('Failed to get metrics by date range: $e');
    }
  }

  @override
  Future<String> createMetrics(BodyMetricsModel metrics) async {
    try {
      await _box.put(metrics.id, metrics);
      return metrics.id;
    } catch (e) {
      throw CacheException('Failed to create metrics: $e');
    }
  }

  @override
  Future<void> updateMetrics(BodyMetricsModel metrics) async {
    try {
      await _box.put(metrics.id, metrics);
    } catch (e) {
      throw CacheException('Failed to update metrics: $e');
    }
  }

  @override
  Future<void> deleteMetrics(String id) async {
    try {
      await _box.delete(id);
    } catch (e) {
      throw CacheException('Failed to delete metrics: $e');
    }
  }
}
