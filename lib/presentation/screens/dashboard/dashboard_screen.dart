import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/utils/date_time_utils.dart';
import '../../../core/utils/analytics_engine.dart';
import '../../../domain/entities/entities.dart';
import '../../providers/providers.dart';
import '../../widgets/dashboard/dashboard_header.dart';
import '../../widgets/dashboard/stats_card.dart';
import '../../widgets/dashboard/recent_workouts_card.dart';
import '../../widgets/dashboard/weekly_summary_card.dart';
import '../../widgets/dashboard/goals_preview_card.dart';
import '../../widgets/common/app_scaffold.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userNotifierProvider);
    final workoutsAsync = ref.watch(workoutsNotifierProvider);
    final goalsAsync = ref.watch(goalsNotifierProvider);
    final weeklySummary = ref.watch(weeklySummaryProvider(
      DateTimeUtils.getStartOfWeek(DateTime.now()),
    ));
    final personalRecords = ref.watch(personalRecordsProvider);

    return AppScaffold(
      currentIndex: 0,
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(workoutsNotifierProvider.notifier).loadWorkouts();
          await ref.read(goalsNotifierProvider.notifier).loadGoals();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              userAsync.when(
                data: (user) => DashboardHeader(user: user),
                loading: () => const DashboardHeader(user: null),
                error: (_, __) => const DashboardHeader(user: null),
              ),
              const SizedBox(height: 24),
              _buildQuickActions(context),
              const SizedBox(height: 24),
              workoutsAsync.when(
                data: (workouts) => StatsCard(
                  totalWorkouts: workouts.length,
                  totalVolume: AnalyticsEngine.calculateTotalVolume(workouts),
                  totalSets: AnalyticsEngine.calculateTotalSets(workouts),
                  thisWeekWorkouts: weeklySummary.workoutCount,
                ),
                loading: () => const StatsCard(
                  totalWorkouts: 0,
                  totalVolume: 0,
                  totalSets: 0,
                  thisWeekWorkouts: 0,
                ),
                error: (_, __) => const StatsCard(
                  totalWorkouts: 0,
                  totalVolume: 0,
                  totalSets: 0,
                  thisWeekWorkouts: 0,
                ),
              ),
              const SizedBox(height: 16),
              WeeklySummaryCard(summary: weeklySummary),
              const SizedBox(height: 16),
              workoutsAsync.when(
                data: (workouts) => RecentWorkoutsCard(
                  workouts: workouts.take(5).toList(),
                  onViewAll: () => context.push(AppRoutes.workoutList),
                ),
                loading: () => const RecentWorkoutsCard(
                  workouts: [],
                  onViewAll: null,
                ),
                error: (_, __) => const RecentWorkoutsCard(
                  workouts: [],
                  onViewAll: null,
                ),
              ),
              const SizedBox(height: 16),
              goalsAsync.when(
                data: (goals) => GoalsPreviewCard(
                  activeGoals: goals
                      .where((g) => g.status == GoalStatus.active)
                      .take(3)
                      .toList(),
                  onViewAll: () => context.push(AppRoutes.goals),
                ),
                loading: () => const GoalsPreviewCard(
                  activeGoals: [],
                  onViewAll: null,
                ),
                error: (_, __) => const GoalsPreviewCard(
                  activeGoals: [],
                  onViewAll: null,
                ),
              ),
              if (personalRecords.isNotEmpty) ...[
                const SizedBox(height: 16),
                _buildPersonalRecordsCard(context, personalRecords.take(3).toList()),
              ],
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _QuickActionButton(
            icon: Icons.fitness_center,
            label: 'Log Workout',
            color: AppColors.primaryLight,
            onTap: () => context.push(AppRoutes.addWorkout),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _QuickActionButton(
            icon: Icons.show_chart,
            label: 'View Progress',
            color: AppColors.secondaryLight,
            onTap: () => context.push(AppRoutes.progress),
          ),
        ),
      ],
    );
  }

  Widget _buildPersonalRecordsCard(
    BuildContext context,
    List<PersonalRecord> records,
  ) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.emoji_events,
                  color: AppColors.progressPositive,
                ),
                const SizedBox(width: 8),
                Text(
                  'Personal Records',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...records.map((record) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.progressPositive,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(record.exerciseName),
                      ),
                      Text(
                        '${record.weight.toStringAsFixed(1)} kg',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${record.reps} reps',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
