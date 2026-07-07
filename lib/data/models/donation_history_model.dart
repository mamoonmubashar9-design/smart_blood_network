import 'package:hive/hive.dart';

part 'donation_history_model.g.dart';

@HiveType(typeId: 5)
class DonationHistoryModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final DateTime donationDate;
  @HiveField(2)
  final int unitsDonated;
  @HiveField(3)
  final String locationName;

  DonationHistoryModel({
    required this.id,
    required this.donationDate,
    required this.unitsDonated,
    required this.locationName,
  });
}