import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../core/constants/app_constants.dart';
import '../../data/datasources/datasources.dart';
import '../../data/models/models.dart';
import '../../data/repositories/repositories.dart';
import '../../domain/repositories/repositories.dart';

final hiveProvider = Provider<HiveInterface>((ref) => Hive);

final userBoxProvider = FutureProvider<Box<UserModel>>((ref) async {
  return await Hive.openBox<UserModel>(AppConstants.hiveUserBox);
});

final workoutBoxProvider = FutureProvider<Box<WorkoutModel>>((ref) async {
  return await Hive.openBox<WorkoutModel>(AppConstants.hiveWorkoutBox);
});

final exerciseBoxProvider = FutureProvider<Box<ExerciseModel>>((ref) async {
  return await Hive.openBox<ExerciseModel>(AppConstants.hiveExerciseBox);
});

final bodyMetricsBoxProvider = FutureProvider<Box<BodyMetricsModel>>((ref) async {
  return await Hive.openBox<BodyMetricsModel>(AppConstants.hiveBodyMetricsBox);
});

final goalsBoxProvider = FutureProvider<Box<GoalModel>>((ref) async {
  return await Hive.openBox<GoalModel>(AppConstants.hiveGoalsBox);
});

final userDataSourceProvider = FutureProvider<UserLocalDataSource>((ref) async {
  final box = await ref.watch(userBoxProvider.future);
  return UserLocalDataSourceImpl(box);
});

final workoutDataSourceProvider = FutureProvider<WorkoutLocalDataSource>((ref) async {
  final box = await ref.watch(workoutBoxProvider.future);
  return WorkoutLocalDataSourceImpl(box);
});

final exerciseDataSourceProvider = FutureProvider<ExerciseLocalDataSource>((ref) async {
  final box = await ref.watch(exerciseBoxProvider.future);
  return ExerciseLocalDataSourceImpl(box);
});

final bodyMetricsDataSourceProvider = FutureProvider<BodyMetricsLocalDataSource>((ref) async {
  final box = await ref.watch(bodyMetricsBoxProvider.future);
  return BodyMetricsLocalDataSourceImpl(box);
});

final goalDataSourceProvider = FutureProvider<GoalLocalDataSource>((ref) async {
  final box = await ref.watch(goalsBoxProvider.future);
  return GoalLocalDataSourceImpl(box);
});

final userRepositoryProvider = FutureProvider<UserRepository>((ref) async {
  final dataSource = await ref.watch(userDataSourceProvider.future);
  return UserRepositoryImpl(dataSource);
});

final workoutRepositoryProvider = FutureProvider<WorkoutRepository>((ref) async {
  final workoutDataSource = await ref.watch(workoutDataSourceProvider.future);
  final exerciseDataSource = await ref.watch(exerciseDataSourceProvider.future);
  return WorkoutRepositoryImpl(workoutDataSource, exerciseDataSource);
});

final exerciseRepositoryProvider = FutureProvider<ExerciseRepository>((ref) async {
  final dataSource = await ref.watch(exerciseDataSourceProvider.future);
  return ExerciseRepositoryImpl(dataSource);
});

final bodyMetricsRepositoryProvider = FutureProvider<BodyMetricsRepository>((ref) async {
  final dataSource = await ref.watch(bodyMetricsDataSourceProvider.future);
  return BodyMetricsRepositoryImpl(dataSource);
});

final goalRepositoryProvider = FutureProvider<GoalRepository>((ref) async {
  final dataSource = await ref.watch(goalDataSourceProvider.future);
  return GoalRepositoryImpl(dataSource);
});
