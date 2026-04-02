import 'package:go_router/go_router.dart';
import '../constants/app_routes.dart';
import '../../presentation/screens/dashboard/dashboard_screen.dart';
import '../../presentation/screens/workout/workout_list_screen.dart';
import '../../presentation/screens/workout/add_workout_screen.dart';
import '../../presentation/screens/progress/progress_screen.dart';
import '../../presentation/screens/goals/goals_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutes.dashboard,
  routes: [
    GoRoute(
      path: AppRoutes.dashboard,
      name: 'dashboard',
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: AppRoutes.workoutList,
      name: 'workouts',
      builder: (context, state) => const WorkoutListScreen(),
    ),
    GoRoute(
      path: AppRoutes.addWorkout,
      name: 'addWorkout',
      builder: (context, state) => const AddWorkoutScreen(),
    ),
    GoRoute(
      path: AppRoutes.progress,
      name: 'progress',
      builder: (context, state) => const ProgressScreen(),
    ),
    GoRoute(
      path: AppRoutes.goals,
      name: 'goals',
      builder: (context, state) => const GoalsScreen(),
    ),
    GoRoute(
      path: AppRoutes.profile,
      name: 'profile',
      builder: (context, state) => const ProfileScreen(),
    ),
  ],
);
