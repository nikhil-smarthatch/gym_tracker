// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'body_metrics_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BodyMetricsModelAdapter extends TypeAdapter<BodyMetricsModel> {
  @override
  final int typeId = 3;

  @override
  BodyMetricsModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BodyMetricsModel(
      id: fields[0] as String,
      date: fields[1] as DateTime,
      weight: fields[2] as double?,
      chest: fields[3] as double?,
      waist: fields[4] as double?,
      arms: fields[5] as double?,
      legs: fields[6] as double?,
      shoulders: fields[7] as double?,
      notes: fields[8] as String?,
      createdAt: fields[9] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, BodyMetricsModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.weight)
      ..writeByte(3)
      ..write(obj.chest)
      ..writeByte(4)
      ..write(obj.waist)
      ..writeByte(5)
      ..write(obj.arms)
      ..writeByte(6)
      ..write(obj.legs)
      ..writeByte(7)
      ..write(obj.shoulders)
      ..writeByte(8)
      ..write(obj.notes)
      ..writeByte(9)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BodyMetricsModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
