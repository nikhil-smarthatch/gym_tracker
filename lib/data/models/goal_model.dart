import 'package:hive/hive.dart';
import '../../domain/entities/goal_entity.dart';

part 'goal_model.g.dart';

@HiveType(typeId: 4)
class GoalModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final int typeIndex;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final String? description;

  @HiveField(4)
  final double targetValue;

  @HiveField(5)
  final double currentValue;

  @HiveField(6)
  final DateTime startDate;

  @HiveField(7)
  final DateTime? targetDate;

  @HiveField(8)
  final int statusIndex;

  @HiveField(9)
  final DateTime createdAt;

  @HiveField(10)
  final DateTime updatedAt;

  GoalModel({
    required this.id,
    required this.typeIndex,
    required this.title,
    this.description,
    required this.targetValue,
    required this.currentValue,
    required this.startDate,
    this.targetDate,
    required this.statusIndex,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GoalModel.fromEntity(GoalEntity entity) {
    return GoalModel(
      id: entity.id,
      typeIndex: GoalType.values.indexOf(entity.type),
      title: entity.title,
      description: entity.description,
      targetValue: entity.targetValue,
      currentValue: entity.currentValue,
      startDate: entity.startDate,
      targetDate: entity.targetDate,
      statusIndex: GoalStatus.values.indexOf(entity.status),
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  GoalEntity toEntity() {
    return GoalEntity(
      id: id,
      type: GoalType.values[typeIndex],
      title: title,
      description: description,
      targetValue: targetValue,
      currentValue: currentValue,
      startDate: startDate,
      targetDate: targetDate,
      status: GoalStatus.values[statusIndex],
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  GoalModel copyWith({
    String? id,
    int? typeIndex,
    String? title,
    String? description,
    double? targetValue,
    double? currentValue,
    DateTime? startDate,
    DateTime? targetDate,
    int? statusIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GoalModel(
      id: id ?? this.id,
      typeIndex: typeIndex ?? this.typeIndex,
      title: title ?? this.title,
      description: description ?? this.description,
      targetValue: targetValue ?? this.targetValue,
      currentValue: currentValue ?? this.currentValue,
      startDate: startDate ?? this.startDate,
      targetDate: targetDate ?? this.targetDate,
      statusIndex: statusIndex ?? this.statusIndex,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
