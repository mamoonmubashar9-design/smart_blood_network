import '../../data/models/directory_model.dart';
import '../../data/models/donation_history_model.dart';

abstract class DirectoryRepository {
  Future<List<DirectoryModel>> fetchLocations();
  Future<void> inverseFavoriteStatus(String id);
  Future<List<DonationHistoryModel>> fetchHistoricalRecords();
  Future<void> insertDonationLog(DonationHistoryModel history);
}