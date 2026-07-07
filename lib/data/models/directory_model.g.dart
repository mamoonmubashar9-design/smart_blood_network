// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'directory_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DirectoryModelAdapter extends TypeAdapter<DirectoryModel> {
  @override
  final int typeId = 4;

  @override
  DirectoryModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DirectoryModel(
      id: fields[0] as String,
      name: fields[1] as String,
      type: fields[2] as String,
      contact: fields[3] as String,
      latitude: fields[4] as double,
      longitude: fields[5] as double,
      isFavorite: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, DirectoryModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.type)
      ..writeByte(3)
      ..write(obj.contact)
      ..writeByte(4)
      ..write(obj.latitude)
      ..writeByte(5)
      ..write(obj.longitude)
      ..writeByte(6)
      ..write(obj.isFavorite);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DirectoryModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
