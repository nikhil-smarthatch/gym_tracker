import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../../domain/entities/entities.dart';
import '../../providers/providers.dart';
import '../../widgets/common/app_scaffold.dart';

class GoalsScreen extends ConsumerWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goalsAsync = ref.watch(goalsNotifierProvider);

    return AppScaffold(
      currentIndex: 3,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddGoalDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('New Goal'),
      ),
      body: goalsAsync.when(
        data: (goals) => _buildGoalsList(context, ref, goals),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
      ),
    );
  }

  Widget _buildGoalsList(
    BuildContext context,
    WidgetRef ref,
    List<GoalEntity> goals,
  ) {
    if (goals.isEmpty) {
      return _buildEmptyState(context);
    }

    final activeGoals = goals.where((g) => g.status == GoalStatus.active).toList();
    final completedGoals =
        goals.where((g) => g.status == GoalStatus.completed).toList();

    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(goalsNotifierProvider.notifier).loadGoals();
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (activeGoals.isNotEmpty) ...[
            _buildSectionHeader(context, 'Active Goals'),
            ...activeGoals.map((goal) => _GoalCard(
                  goal: goal,
                  onUpdate: () => _showUpdateGoalDialog(context, ref, goal),
                  onComplete: () {
                    ref.read(goalsNotifierProvider.notifier).completeGoal(goal);
                  },
                )),
          ],
          if (completedGoals.isNotEmpty) ...[
            const SizedBox(height: 24),
            _buildSectionHeader(context, 'Completed Goals'),
            ...completedGoals.map((goal) => _GoalCard(
                  goal: goal,
                  onUpdate: null,
                  onComplete: null,
                )),
          ],
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.flag_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            'No goals set',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the + button to set your first goal',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.outline,
            ),
      ),
    );
  }

  void _showAddGoalDialog(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _AddGoalDialog(
        onAdd: (title, type, target, deadline) {
          final goal = GoalEntity(
            id: const Uuid().v4(),
            type: type,
            title: title,
            description: null,
            targetValue: target,
            currentValue: 0,
            startDate: DateTime.now(),
            targetDate: deadline,
            status: GoalStatus.active,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          );
          ref.read(goalsNotifierProvider.notifier).createGoal(goal);
          context.pop();
        },
      ),
    );
  }

  void _showUpdateGoalDialog(
    BuildContext context,
    WidgetRef ref,
    GoalEntity goal,
  ) {
    final controller = TextEditingController(
      text: goal.currentValue.toString(),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Update ${goal.title}'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Current Value',
          ),
          keyboardType: TextInputType.number,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final value = double.tryParse(controller.text);
              if (value != null) {
                ref.read(goalsNotifierProvider.notifier).updateGoal(
                  goal.copyWith(currentValue: value),
                );
              }
              context.pop();
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final GoalEntity goal;
  final VoidCallback? onUpdate;
  final VoidCallback? onComplete;

  const _GoalCard({
    required this.goal,
    this.onUpdate,
    this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = goal.progressPercentage / 100;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onUpdate,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      goal.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (goal.status == GoalStatus.completed)
                    const Icon(Icons.check_circle, color: Colors.green)
                  else if (onComplete != null)
                    IconButton(
                      onPressed: onComplete,
                      icon: const Icon(Icons.check_circle_outline),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: progress,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                valueColor: AlwaysStoppedAnimation<Color>(
                  goal.isCompleted ? Colors.green : theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${goal.currentValue.toStringAsFixed(1)} / ${goal.targetValue.toStringAsFixed(1)}',
                    style: theme.textTheme.bodySmall,
                  ),
                  Text(
                    '${goal.progressPercentage.toStringAsFixed(0)}%',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddGoalDialog extends StatefulWidget {
  final Function(String title, GoalType type, double target, DateTime? deadline)
      onAdd;

  const _AddGoalDialog({required this.onAdd});

  @override
  State<_AddGoalDialog> createState() => _AddGoalDialogState();
}

class _AddGoalDialogState extends State<_AddGoalDialog> {
  final _titleController = TextEditingController();
  final _targetController = TextEditingController();
  GoalType _selectedType = GoalType.strength;
  DateTime? _deadline;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'New Goal',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Goal Title',
              hintText: 'e.g., Bench Press 100kg',
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<GoalType>(
            value: _selectedType,
            decoration: const InputDecoration(
              labelText: 'Goal Type',
            ),
            items: GoalType.values.map((type) {
              return DropdownMenuItem(
                value: type,
                child: Text(type.name),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => _selectedType = value);
              }
            },
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _targetController,
            decoration: const InputDecoration(
              labelText: 'Target Value',
              hintText: 'e.g., 100',
            ),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: Text(_deadline == null
                ? 'Set Deadline (Optional)'
                : 'Deadline: ${_deadline!.day}/${_deadline!.month}/${_deadline!.year}'),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now().add(const Duration(days: 30)),
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 365)),
              );
              if (picked != null) {
                setState(() => _deadline = picked);
              }
            },
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              if (_titleController.text.isNotEmpty &&
                  _targetController.text.isNotEmpty) {
                final target = double.tryParse(_targetController.text);
                if (target != null) {
                  widget.onAdd(
                    _titleController.text,
                    _selectedType,
                    target,
                    _deadline,
                  );
                }
              }
            },
            child: const Text('Create Goal'),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
