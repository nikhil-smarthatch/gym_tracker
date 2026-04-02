import 'package:hive/hive.dart';
import '../../core/errors/exceptions.dart';
import '../models/goal_model.dart';

abstract class GoalLocalDataSource {
  Future<List<GoalModel>> getAllGoals();
  Future<List<GoalModel>> getGoalsByStatus(int statusIndex);
  Future<GoalModel?> getGoalById(String id);
  Future<String> createGoal(GoalModel goal);
  Future<void> updateGoal(GoalModel goal);
  Future<void> deleteGoal(String id);
}

class GoalLocalDataSourceImpl implements GoalLocalDataSource {
  final Box<GoalModel> _box;

  GoalLocalDataSourceImpl(this._box);

  @override
  Future<List<GoalModel>> getAllGoals() async {
    try {
      return _box.values.toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (e) {
      throw CacheException('Failed to get goals: $e');
    }
  }

  @override
  Future<List<GoalModel>> getGoalsByStatus(int statusIndex) async {
    try {
      return _box.values
          .where((goal) => goal.statusIndex == statusIndex)
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (e) {
      throw CacheException('Failed to get goals by status: $e');
    }
  }

  @override
  Future<GoalModel?> getGoalById(String id) async {
    try {
      return _box.get(id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<String> createGoal(GoalModel goal) async {
    try {
      await _box.put(goal.id, goal);
      return goal.id;
    } catch (e) {
      throw CacheException('Failed to create goal: $e');
    }
  }

  @override
  Future<void> updateGoal(GoalModel goal) async {
    try {
      await _box.put(goal.id, goal);
    } catch (e) {
      throw CacheException('Failed to update goal: $e');
    }
  }

  @override
  Future<void> deleteGoal(String id) async {
    try {
      await _box.delete(id);
    } catch (e) {
      throw CacheException('Failed to delete goal: $e');
    }
  }
}
