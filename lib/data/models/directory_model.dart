import 'package:hive/hive.dart';

part 'directory_model.g.dart';

@HiveType(typeId: 4)
class DirectoryModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String type; // 'Hospital' or 'BloodBank'
  @HiveField(3)
  final String contact;
  @HiveField(4)
  final double latitude;
  @HiveField(5)
  final double longitude;
  @HiveField(6)
  bool isFavorite;

  DirectoryModel({
    required this.id,
    required this.name,
    required this.type,
    required this.contact,
    required this.latitude,
    required this.longitude,
    this.isFavorite = false,
  });
}