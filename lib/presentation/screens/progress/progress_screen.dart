import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/utils/date_time_utils.dart';
import '../../../core/utils/analytics_engine.dart';
import '../../providers/providers.dart';
import '../../widgets/common/app_scaffold.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exerciseProgress = ref.watch(exerciseProgressProvider);
    final personalRecords = ref.watch(personalRecordsProvider);

    return AppScaffold(
      currentIndex: 2,
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            const TabBar(
              tabs: [
                Tab(text: 'Exercise Progress', icon: Icon(Icons.trending_up)),
                Tab(text: 'Records', icon: Icon(Icons.emoji_events)),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildExerciseProgressTab(context, exerciseProgress),
                  _buildRecordsTab(context, personalRecords),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExerciseProgressTab(
    BuildContext context,
    List<ExerciseProgress> progresses,
  ) {
    if (progresses.isEmpty) {
      return _buildEmptyState(
        context,
        'No exercise data yet',
        'Log workouts to see your progress',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: progresses.length,
      itemBuilder: (context, index) {
        final progress = progresses[index];
        return _ExerciseProgressCard(progress: progress);
      },
    );
  }

  Widget _buildRecordsTab(
    BuildContext context,
    List<PersonalRecord> records,
  ) {
    if (records.isEmpty) {
      return _buildEmptyState(
        context,
        'No records yet',
        'Keep training to set personal records',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: records.length,
      itemBuilder: (context, index) {
        final record = records[index];
        return _PersonalRecordCard(record: record);
      },
    );
  }

  Widget _buildEmptyState(BuildContext context, String title, String subtitle) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.show_chart_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
        ],
      ),
    );
  }
}

class _ExerciseProgressCard extends StatelessWidget {
  final ExerciseProgress progress;

  const _ExerciseProgressCard({required this.progress});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final trendColor = progress.isProgressing
        ? Colors.green
        : progress.isDeclining
            ? Colors.red
            : Colors.orange;
    final trendIcon = progress.isProgressing
        ? Icons.trending_up
        : progress.isDeclining
            ? Icons.trending_down
            : Icons.trending_flat;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    progress.exerciseName,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Icon(trendIcon, color: trendColor),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildStat(
                  context,
                  'Current Max',
                  '${progress.currentMaxWeight.toStringAsFixed(1)} kg',
                ),
                const SizedBox(width: 16),
                _buildStat(
                  context,
                  'Est. 1RM',
                  '${progress.estimatedOneRepMax.toStringAsFixed(1)} kg',
                ),
                const SizedBox(width: 16),
                _buildStat(
                  context,
                  'Sessions',
                  '${progress.entries.length}',
                ),
              ],
            ),
            if (progress.entries.length >= 2) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: trendColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${progress.trendPercentage >= 0 ? '+' : ''}${progress.trendPercentage.toStringAsFixed(1)}% trend',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: trendColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStat(BuildContext context, String label, String value) {
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _PersonalRecordCard extends StatelessWidget {
  final PersonalRecord record;

  const _PersonalRecordCard({required this.record});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.amber.withOpacity(0.2),
          child: const Icon(Icons.emoji_events, color: Colors.amber),
        ),
        title: Text(
          record.exerciseName,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          DateTimeUtils.formatDate(record.date),
          style: theme.textTheme.bodySmall,
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${record.weight.toStringAsFixed(1)} kg',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${record.reps} reps',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
