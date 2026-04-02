import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import '../../../domain/entities/entities.dart';
import '../../providers/providers.dart';
import '../../widgets/common/app_scaffold.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userNotifierProvider);

    return AppScaffold(
      currentIndex: 4,
      body: userAsync.when(
        data: (user) {
          if (user == null) {
            return _buildCreateProfile(context, ref);
          }
          return _buildProfileView(context, ref, user);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
      ),
    );
  }

  Widget _buildCreateProfile(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_outline,
            size: 80,
            color: Theme.of(context).colorScheme.outline,
          ),
          const SizedBox(height: 24),
          Text(
            'Welcome to Gym Tracker!',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          Text(
            'Let\'s set up your profile',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
          const SizedBox(height: 32),
          FilledButton(
            onPressed: () => _showEditProfileDialog(context, ref, null),
            child: const Text('Create Profile'),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileView(BuildContext context, WidgetRef ref, UserEntity user) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Icon(
              Icons.person,
              size: 50,
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            user.name,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (user.goal != null) ...[
            const SizedBox(height: 4),
            Text(
              user.goal!,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
          ],
          const SizedBox(height: 32),
          _buildStatsCard(user),
          const SizedBox(height: 16),
          _buildActionList(context, ref, user),
        ],
      ),
    );
  }

  Widget _buildStatsCard(UserEntity user) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            if (user.age != null)
              Expanded(
                child: _buildStat('Age', '${user.age} years'),
              ),
            if (user.height != null)
              Expanded(
                child: _buildStat('Height', '${user.height} cm'),
              ),
            if (user.weight != null)
              Expanded(
                child: _buildStat('Weight', '${user.weight} kg'),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildActionList(BuildContext context, WidgetRef ref, UserEntity user) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.edit),
          title: const Text('Edit Profile'),
          onTap: () => _showEditProfileDialog(context, ref, user),
        ),
        ListTile(
          leading: const Icon(Icons.delete_outline, color: Colors.red),
          title: const Text('Delete All Data', style: TextStyle(color: Colors.red)),
          onTap: () => _confirmDeleteAll(context, ref),
        ),
      ],
    );
  }

  void _showEditProfileDialog(
    BuildContext context,
    WidgetRef ref,
    UserEntity? existingUser,
  ) {
    final nameController = TextEditingController(text: existingUser?.name ?? '');
    final ageController = TextEditingController(
      text: existingUser?.age?.toString() ?? '',
    );
    final heightController = TextEditingController(
      text: existingUser?.height?.toString() ?? '',
    );
    final weightController = TextEditingController(
      text: existingUser?.weight?.toString() ?? '',
    );
    final goalController = TextEditingController(text: existingUser?.goal ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(existingUser == null ? 'Create Profile' : 'Edit Profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: ageController,
                decoration: const InputDecoration(
                  labelText: 'Age',
                  prefixIcon: Icon(Icons.cake),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: heightController,
                decoration: const InputDecoration(
                  labelText: 'Height (cm)',
                  prefixIcon: Icon(Icons.height),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: weightController,
                decoration: const InputDecoration(
                  labelText: 'Weight (kg)',
                  prefixIcon: Icon(Icons.monitor_weight),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: goalController,
                decoration: const InputDecoration(
                  labelText: 'Fitness Goal',
                  prefixIcon: Icon(Icons.flag),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final now = DateTime.now();
              final user = UserEntity(
                id: existingUser?.id ?? const Uuid().v4(),
                name: nameController.text,
                age: int.tryParse(ageController.text),
                height: double.tryParse(heightController.text),
                weight: double.tryParse(weightController.text),
                goal: goalController.text.isEmpty ? null : goalController.text,
                createdAt: existingUser?.createdAt ?? now,
                updatedAt: now,
              );

              if (existingUser == null) {
                ref.read(userNotifierProvider.notifier).createUser(user);
              } else {
                ref.read(userNotifierProvider.notifier).updateUser(user);
              }
              context.pop();
            },
            child: Text(existingUser == null ? 'Create' : 'Save'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteAll(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete All Data?'),
        content: const Text(
          'This will permanently delete all your workouts, exercises, goals, and profile data. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              ref.read(userNotifierProvider.notifier).deleteUser();
              context.pop();
            },
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Delete All'),
          ),
        ],
      ),
    );
  }
}
