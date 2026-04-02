import '../../core/constants/app_constants.dart';
import '../../core/utils/math_utils.dart';
import '../../domain/entities/exercise_entity.dart';
import '../../domain/entities/workout_entity.dart';

enum TrendDirection {
  increasing,
  decreasing,
  stable,
}

class ExerciseProgress {
  final String exerciseName;
  final List<ExerciseEntity> entries;
  final TrendDirection trend;
  final double trendPercentage;
  final double currentMaxWeight;
  final double estimatedOneRepMax;
  final double totalVolumeProgress;

  ExerciseProgress({
    required this.exerciseName,
    required this.entries,
    required this.trend,
    required this.trendPercentage,
    required this.currentMaxWeight,
    required this.estimatedOneRepMax,
    required this.totalVolumeProgress,
  });

  bool get isProgressing => trend == TrendDirection.increasing;
  bool get isPlateau => trend == TrendDirection.stable;
  bool get isDeclining => trend == TrendDirection.decreasing;
}

class WeeklySummary {
  final DateTime weekStart;
  final DateTime weekEnd;
  final int workoutCount;
  final int totalSets;
  final double totalVolume;
  final int totalExercises;
  final double averageWorkoutDuration;
  final List<String> exercisedMuscleGroups;

  WeeklySummary({
    required this.weekStart,
    required this.weekEnd,
    required this.workoutCount,
    required this.totalSets,
    required this.totalVolume,
    required this.totalExercises,
    required this.averageWorkoutDuration,
    required this.exercisedMuscleGroups,
  });
}

class PersonalRecord {
  final String exerciseName;
  final double weight;
  final int reps;
  final DateTime date;
  final double estimatedOneRepMax;

  PersonalRecord({
    required this.exerciseName,
    required this.weight,
    required this.reps,
    required this.date,
    required this.estimatedOneRepMax,
  });
}

class AnalyticsEngine {
  AnalyticsEngine._();

  static TrendDirection calculateTrend(List<double> values) {
    if (values.length < AppConstants.trendAnalysisEntries) {
      return TrendDirection.stable;
    }

    final recent = values.take(AppConstants.trendAnalysisEntries).toList();
    final trend = MathUtils.calculateTrend(recent);

    if (trend > 2.5) return TrendDirection.increasing;
    if (trend < -2.5) return TrendDirection.decreasing;
    return TrendDirection.stable;
  }

  static ExerciseProgress analyzeExerciseProgress(
    String exerciseName,
    List<ExerciseEntity> exercises,
  ) {
    if (exercises.isEmpty) {
      return ExerciseProgress(
        exerciseName: exerciseName,
        entries: [],
        trend: TrendDirection.stable,
        trendPercentage: 0,
        currentMaxWeight: 0,
        estimatedOneRepMax: 0,
        totalVolumeProgress: 0,
      );
    }

    final sorted = List<ExerciseEntity>.from(exercises)
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));

    final weights = sorted.map((e) => e.weight).toList();
    final volumes = sorted.map((e) => e.volume).toList();

    final trend = calculateTrend(weights);
    final trendPercentage = MathUtils.calculateTrend(weights);

    final currentMaxWeight = weights.last;
    final maxWeightEntry = sorted.reduce(
      (max, e) => e.weight > max.weight ? e : max,
    );

    final estimatedOneRepMax = MathUtils.calculateOneRepMax(
      maxWeightEntry.weight,
      maxWeightEntry.reps,
    );

    final volumeProgress = volumes.length >= 2
        ? ((volumes.last - volumes.first) / volumes.first) * 100
        : 0.0;

    return ExerciseProgress(
      exerciseName: exerciseName,
      entries: sorted,
      trend: trend,
      trendPercentage: trendPercentage,
      currentMaxWeight: currentMaxWeight,
      estimatedOneRepMax: estimatedOneRepMax,
      totalVolumeProgress: volumeProgress,
    );
  }

  static WeeklySummary generateWeeklySummary(
    DateTime weekStart,
    List<WorkoutEntity> workouts,
  ) {
    final weekEnd = weekStart.add(const Duration(days: 6));

    final weekWorkouts = workouts.where((w) {
      final date = w.date;
      return date.isAfter(weekStart.subtract(const Duration(days: 1))) &&
          date.isBefore(weekEnd.add(const Duration(days: 1)));
    }).toList();

    int totalSets = 0;
    double totalVolume = 0;
    int totalExercises = 0;
    double totalDuration = 0;
    final exerciseNames = <String>{};

    for (final workout in weekWorkouts) {
      totalSets += workout.totalSets;
      totalVolume += workout.totalVolume;
      totalExercises += workout.totalExercises;
      totalDuration += workout.duration.inMinutes.toDouble();
      exerciseNames.addAll(workout.exercises.map((e) => e.name));
    }

    final avgDuration = weekWorkouts.isNotEmpty
        ? totalDuration / weekWorkouts.length
        : 0.0;

    return WeeklySummary(
      weekStart: weekStart,
      weekEnd: weekEnd,
      workoutCount: weekWorkouts.length,
      totalSets: totalSets,
      totalVolume: totalVolume,
      totalExercises: totalExercises,
      averageWorkoutDuration: avgDuration,
      exercisedMuscleGroups: exerciseNames.toList(),
    );
  }

  static List<PersonalRecord> findPersonalRecords(
    List<ExerciseEntity> exercises,
  ) {
    final recordsByExercise = <String, PersonalRecord>{};

    for (final exercise in exercises) {
      final estimated1RM = MathUtils.calculateOneRepMax(
        exercise.weight,
        exercise.reps,
      );

      final currentRecord = recordsByExercise[exercise.name];
      if (currentRecord == null ||
          estimated1RM > currentRecord.estimatedOneRepMax) {
        recordsByExercise[exercise.name] = PersonalRecord(
          exerciseName: exercise.name,
          weight: exercise.weight,
          reps: exercise.reps,
          date: exercise.createdAt,
          estimatedOneRepMax: estimated1RM,
        );
      }
    }

    return recordsByExercise.values.toList()
      ..sort((a, b) => b.estimatedOneRepMax.compareTo(a.estimatedOneRepMax));
  }

  static double calculateTotalVolume(List<WorkoutEntity> workouts) {
    return workouts.fold(0.0, (sum, w) => sum + w.totalVolume);
  }

  static int calculateTotalWorkouts(List<WorkoutEntity> workouts) {
    return workouts.length;
  }

  static int calculateTotalSets(List<WorkoutEntity> workouts) {
    return workouts.fold(0, (sum, w) => sum + w.totalSets);
  }

  static double calculateAverageVolumePerWorkout(List<WorkoutEntity> workouts) {
    if (workouts.isEmpty) return 0;
    return calculateTotalVolume(workouts) / workouts.length;
  }

  static Map<String, double> calculateVolumeByExercise(
    List<ExerciseEntity> exercises,
  ) {
    final volumeByExercise = <String, double>{};

    for (final exercise in exercises) {
      volumeByExercise[exercise.name] =
          (volumeByExercise[exercise.name] ?? 0) + exercise.volume;
    }

    return volumeByExercise;
  }

  static List<String> identifyWeakPoints(List<ExerciseProgress> progresses) {
    final weakPoints = <String>[];

    for (final progress in progresses) {
      if (progress.isDeclining) {
        weakPoints.add(progress.exerciseName);
      }
    }

    return weakPoints;
  }

  static List<String> identifyStrengths(List<ExerciseProgress> progresses) {
    final strengths = <String>[];

    for (final progress in progresses) {
      if (progress.isProgressing) {
        strengths.add(progress.exerciseName);
      }
    }

    return strengths;
  }
}
