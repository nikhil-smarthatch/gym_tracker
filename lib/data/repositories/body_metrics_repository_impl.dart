import 'package:fpdart/fpdart.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/body_metrics_entity.dart';
import '../../domain/repositories/body_metrics_repository.dart';
import '../datasources/body_metrics_local_datasource.dart';
import '../models/body_metrics_model.dart';

class BodyMetricsRepositoryImpl implements BodyMetricsRepository {
  final BodyMetricsLocalDataSource _dataSource;

  BodyMetricsRepositoryImpl(this._dataSource);

  @override
  Future<Result<List<BodyMetricsEntity>>> getAllMetrics() async {
    try {
      final models = await _dataSource.getAllMetrics();
      return Right(models.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<BodyMetricsEntity?>> getLatestMetrics() async {
    try {
      final model = await _dataSource.getLatestMetrics();
      return Right(model?.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<BodyMetricsEntity?>> getMetricsById(String id) async {
    try {
      final model = await _dataSource.getMetricsById(id);
      return Right(model?.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<List<BodyMetricsEntity>>> getMetricsByDateRange(
    DateTime start,
    DateTime end,
  ) async {
    try {
      final models = await _dataSource.getMetricsByDateRange(start, end);
      return Right(models.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<BodyMetricsEntity>> createMetrics(
    BodyMetricsEntity metrics,
  ) async {
    try {
      final model = BodyMetricsModel.fromEntity(metrics);
      await _dataSource.createMetrics(model);
      return Right(metrics);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<BodyMetricsEntity>> updateMetrics(
    BodyMetricsEntity metrics,
  ) async {
    try {
      final model = BodyMetricsModel.fromEntity(metrics);
      await _dataSource.updateMetrics(model);
      return Right(metrics);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Result<void>> deleteMetrics(String id) async {
    try {
      await _dataSource.deleteMetrics(id);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
