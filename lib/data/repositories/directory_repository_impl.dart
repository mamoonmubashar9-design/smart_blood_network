import 'package:hive/hive.dart';
import '../../domain/repositories/directory_repository.dart';
import '../models/directory_model.dart';
import '../models/donation_history_model.dart';

class DirectoryRepositoryImpl implements DirectoryRepository {
  final String _dirBox = 'directory_box';
  final String _histBox = 'history_box';

  @override
  Future<List<DirectoryModel>> fetchLocations() async {
    final box = await Hive.openBox<DirectoryModel>(_dirBox);
    if (box.isEmpty) {
      await box.addAll([
        DirectoryModel(id: 'd1', name: 'Rawalpindi Regional Blood Center', type: 'BloodBank', contact: '051-929001', latitude: 33.6424, longitude: 73.0779),
        DirectoryModel(id: 'd2', name: 'Holy Family Specialist Hospital', type: 'Hospital', contact: '051-444555', latitude: 33.7030, longitude: 73.0519),
        DirectoryModel(id: 'd3', name: 'PIMS Federal Blood Drive Unit', type: 'BloodBank', contact: '051-555666', latitude: 33.6844, longitude: 73.0479),
      ]);
    }
    return box.values.toList();
  }

  @override
  Future<void> inverseFavoriteStatus(String id) async {
    final box = await Hive.openBox<DirectoryModel>(_dirBox);
    final element = box.values.firstWhere((e) => e.id == id);
    element.isFavorite = !element.isFavorite;
    await element.save();
  }

  @override
  Future<List<DonationHistoryModel>> fetchHistoricalRecords() async {
    final box = await Hive.openBox<DonationHistoryModel>(_histBox);
    if (box.isEmpty) {
      await box.addAll([
        DonationHistoryModel(id: 'h1', donationDate: DateTime.now().subtract(const Duration(days: 100)), unitsDonated: 1, locationName: 'PIMS Blood Bank'),
        DonationHistoryModel(id: 'h2', donationDate: DateTime.now().subtract(const Duration(days: 220)), unitsDonated: 2, locationName: 'Holy Family Base'),
      ]);
    }
    return box.values.toList();
  }

  @override
  Future<void> insertDonationLog(DonationHistoryModel history) async {
    final box = await Hive.openBox<DonationHistoryModel>(_histBox);
    await box.put(history.id, history);
  }
}