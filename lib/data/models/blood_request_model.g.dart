// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blood_request_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BloodRequestModelAdapter extends TypeAdapter<BloodRequestModel> {
  @override
  final int typeId = 2;

  @override
  BloodRequestModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BloodRequestModel(
      id: fields[0] as String,
      patientOrHospitalName: fields[1] as String,
      bloodGroup: fields[2] as String,
      requiredUnits: fields[3] as int,
      hospitalDetails: fields[4] as String,
      emergencyNotes: fields[5] as String,
      latitude: fields[6] as double,
      longitude: fields[7] as double,
      createdAt: fields[8] as DateTime,
      status: fields[9] as String,
    );
  }

  @override
  void write(BinaryWriter writer, BloodRequestModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.patientOrHospitalName)
      ..writeByte(2)
      ..write(obj.bloodGroup)
      ..writeByte(3)
      ..write(obj.requiredUnits)
      ..writeByte(4)
      ..write(obj.hospitalDetails)
      ..writeByte(5)
      ..write(obj.emergencyNotes)
      ..writeByte(6)
      ..write(obj.latitude)
      ..writeByte(7)
      ..write(obj.longitude)
      ..writeByte(8)
      ..write(obj.createdAt)
      ..writeByte(9)
      ..write(obj.status);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BloodRequestModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
