import 'package:equatable/equatable.dart';

enum GoalType { weightLoss, muscleGain, strength, endurance, maintenance }

enum GoalStatus { active, completed, abandoned }

class GoalEntity extends Equatable {
  final String id;
  final GoalType type;
  final String title;
  final String? description;
  final double targetValue;
  final double currentValue;
  final DateTime startDate;
  final DateTime? targetDate;
  final GoalStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const GoalEntity({
    required this.id,
    required this.type,
    required this.title,
    this.description,
    required this.targetValue,
    required this.currentValue,
    required this.startDate,
    this.targetDate,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  double get progressPercentage {
    if (targetValue == 0) return 0;
    final percentage = (currentValue / targetValue) * 100;
    return percentage.clamp(0, 100);
  }

  double get remainingValue => targetValue - currentValue;

  bool get isCompleted => currentValue >= targetValue;

  GoalEntity copyWith({
    String? id,
    GoalType? type,
    String? title,
    String? description,
    double? targetValue,
    double? currentValue,
    DateTime? startDate,
    DateTime? targetDate,
    GoalStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GoalEntity(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      description: description ?? this.description,
      targetValue: targetValue ?? this.targetValue,
      currentValue: currentValue ?? this.currentValue,
      startDate: startDate ?? this.startDate,
      targetDate: targetDate ?? this.targetDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        type,
        title,
        description,
        targetValue,
        currentValue,
        startDate,
        targetDate,
        status,
        createdAt,
        updatedAt,
      ];
}
