import '../../core/errors/failures.dart';
import '../../domain/entities/body_metrics_entity.dart';
import '../../domain/repositories/body_metrics_repository.dart';

class GetAllMetrics {
  final BodyMetricsRepository _repository;

  GetAllMetrics(this._repository);

  Future<Result<List<BodyMetricsEntity>>> call() => _repository.getAllMetrics();
}

class GetLatestMetrics {
  final BodyMetricsRepository _repository;

  GetLatestMetrics(this._repository);

  Future<Result<BodyMetricsEntity?>> call() => _repository.getLatestMetrics();
}

class GetMetricsById {
  final BodyMetricsRepository _repository;

  GetMetricsById(this._repository);

  Future<Result<BodyMetricsEntity?>> call(String id) =>
      _repository.getMetricsById(id);
}

class GetMetricsByDateRange {
  final BodyMetricsRepository _repository;

  GetMetricsByDateRange(this._repository);

  Future<Result<List<BodyMetricsEntity>>> call(DateTime start, DateTime end) =>
      _repository.getMetricsByDateRange(start, end);
}

class CreateMetrics {
  final BodyMetricsRepository _repository;

  CreateMetrics(this._repository);

  Future<Result<BodyMetricsEntity>> call(BodyMetricsEntity metrics) =>
      _repository.createMetrics(metrics);
}

class UpdateMetrics {
  final BodyMetricsRepository _repository;

  UpdateMetrics(this._repository);

  Future<Result<BodyMetricsEntity>> call(BodyMetricsEntity metrics) =>
      _repository.updateMetrics(metrics);
}

class DeleteMetrics {
  final BodyMetricsRepository _repository;

  DeleteMetrics(this._repository);

  Future<Result<void>> call(String id) => _repository.deleteMetrics(id);
}
