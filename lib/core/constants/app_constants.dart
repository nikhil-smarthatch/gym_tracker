class AppConstants {
  AppConstants._();

  static const String appName = 'Gym Tracker';
  static const String appVersion = '1.0.0';

  static const String hiveUserBox = 'user_box';
  static const String hiveWorkoutBox = 'workout_box';
  static const String hiveExerciseBox = 'exercise_box';
  static const String hiveBodyMetricsBox = 'body_metrics_box';
  static const String hiveGoalsBox = 'goals_box';

  static const int maxRecentWorkouts = 10;
  static const int trendAnalysisEntries = 5;

  static const List<String> defaultExercises = [
    'Bench Press',
    'Squat',
    'Deadlift',
    'Overhead Press',
    'Barbell Row',
    'Pull Up',
    'Dumbbell Curl',
    'Tricep Extension',
    'Leg Press',
    'Lat Pulldown',
    'Cable Fly',
    'Leg Curl',
    'Calf Raise',
    'Plank',
    'Russian Twist',
  ];

  static const List<String> workoutTypes = [
    'Push',
    'Pull',
    'Legs',
    'Upper Body',
    'Lower Body',
    'Full Body',
    'Cardio',
    'Custom',
  ];

  static const List<String> goalTypes = [
    'Weight Loss',
    'Muscle Gain',
    'Strength',
    'Endurance',
    'Maintenance',
  ];

  static const List<String> measurementTypes = [
    'Weight',
    'Chest',
    'Waist',
    'Arms',
    'Legs',
    'Shoulders',
  ];
}
