import '../../core/errors/failures.dart';
import '../../domain/entities/body_metrics_entity.dart';

abstract class BodyMetricsRepository {
  Future<Result<List<BodyMetricsEntity>>> getAllMetrics();
  Future<Result<BodyMetricsEntity?>> getLatestMetrics();
  Future<Result<BodyMetricsEntity?>> getMetricsById(String id);
  Future<Result<List<BodyMetricsEntity>>> getMetricsByDateRange(
    DateTime start,
    DateTime end,
  );
  Future<Result<BodyMetricsEntity>> createMetrics(BodyMetricsEntity metrics);
  Future<Result<BodyMetricsEntity>> updateMetrics(BodyMetricsEntity metrics);
  Future<Result<void>> deleteMetrics(String id);
}
