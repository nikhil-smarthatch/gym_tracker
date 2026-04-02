import 'package:flutter/material.dart';
import '../../../core/utils/analytics_engine.dart';
import '../../../core/utils/date_time_utils.dart';

class WeeklySummaryCard extends StatelessWidget {
  final WeeklySummary summary;

  const WeeklySummaryCard({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'This Week',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: summary.workoutCount > 0
                        ? theme.colorScheme.primaryContainer
                        : theme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    summary.workoutCount > 0
                        ? '${summary.workoutCount} workouts'
                        : 'No workouts',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: summary.workoutCount > 0
                          ? theme.colorScheme.onPrimaryContainer
                          : theme.colorScheme.outline,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${DateTimeUtils.formatMonthDay(summary.weekStart)} - ${DateTimeUtils.formatMonthDay(summary.weekEnd)}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
            const SizedBox(height: 16),
            if (summary.workoutCount > 0) ...[
              Row(
                children: [
                  Expanded(
                    child: _buildSummaryItem(
                      context,
                      icon: Icons.repeat,
                      value: summary.totalSets.toString(),
                      label: 'Total Sets',
                    ),
                  ),
                  Expanded(
                    child: _buildSummaryItem(
                      context,
                      icon: Icons.fitness_center,
                      value: summary.totalExercises.toString(),
                      label: 'Exercises',
                    ),
                  ),
                  Expanded(
                    child: _buildSummaryItem(
                      context,
                      icon: Icons.speed,
                      value: '${(summary.totalVolume / 1000).toStringAsFixed(1)}k',
                      label: 'Volume',
                    ),
                  ),
                ],
              ),
              if (summary.exercisedMuscleGroups.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: summary.exercisedMuscleGroups
                      .take(5)
                      .map((name) => Chip(
                            label: Text(name),
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ))
                      .toList(),
                ),
              ],
            ] else
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Start logging workouts this week!',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(
    BuildContext context, {
    required IconData icon,
    required String value,
    required String label,
  }) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Icon(icon, size: 20, color: theme.colorScheme.outline),
        const SizedBox(height: 4),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.outline,
          ),
        ),
      ],
    );
  }
}
