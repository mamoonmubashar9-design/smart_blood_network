import 'package:hive/hive.dart';

part 'blood_request_model.g.dart';

@HiveType(typeId: 2)
class BloodRequestModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String patientOrHospitalName;

  @HiveField(2)
  final String bloodGroup;

  @HiveField(3)
  final int requiredUnits;

  @HiveField(4)
  final String hospitalDetails;

  @HiveField(5)
  final String emergencyNotes;

  @HiveField(6)
  final double latitude;

  @HiveField(7)
  final double longitude;

  @HiveField(8)
  final DateTime createdAt;

  @HiveField(9)
  final String status; // 'PENDING', 'FULFILLED'

  BloodRequestModel({
    required this.id,
    required this.patientOrHospitalName,
    required this.bloodGroup,
    required this.requiredUnits,
    required this.hospitalDetails,
    required this.emergencyNotes,
    required this.latitude,
    required this.longitude,
    required this.createdAt,
    this.status = 'PENDING',
  });
}