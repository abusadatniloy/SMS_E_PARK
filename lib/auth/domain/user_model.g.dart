// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserImplAdapter extends TypeAdapter<_$UserImpl> {
  @override
  final int typeId = 0;

  @override
  _$UserImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$UserImpl(
      name: fields[0] as String,
      buildingName: fields[1] as String,
      buildingImage: fields[2] as String,
      corporateNumber: fields[3] as String,
      province: fields[4] as String,
      buildingAddress: fields[5] as String,
      token: fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, _$UserImpl obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.buildingName)
      ..writeByte(2)
      ..write(obj.buildingImage)
      ..writeByte(3)
      ..write(obj.corporateNumber)
      ..writeByte(4)
      ..write(obj.province)
      ..writeByte(5)
      ..write(obj.buildingAddress)
      ..writeByte(6)
      ..write(obj.token);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserImplAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
