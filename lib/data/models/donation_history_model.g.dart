// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation_history_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DonationHistoryModelAdapter extends TypeAdapter<DonationHistoryModel> {
  @override
  final int typeId = 5;

  @override
  DonationHistoryModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DonationHistoryModel(
      id: fields[0] as String,
      donationDate: fields[1] as DateTime,
      unitsDonated: fields[2] as int,
      locationName: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, DonationHistoryModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.donationDate)
      ..writeByte(2)
      ..write(obj.unitsDonated)
      ..writeByte(3)
      ..write(obj.locationName);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DonationHistoryModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
