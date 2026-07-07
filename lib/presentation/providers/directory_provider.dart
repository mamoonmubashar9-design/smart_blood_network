import 'package:flutter/material.dart';
import '../../data/models/directory_model.dart';
import '../../data/models/donation_history_model.dart';
import '../../domain/repositories/directory_repository.dart';

class DirectoryProvider with ChangeNotifier {
  final DirectoryRepository repository;
  List<DirectoryModel> _cachedEntries = [];
  List<DonationHistoryModel> _cachedLogs = [];

  List<DirectoryModel> get hospitals => _cachedEntries.where((element) => element.type == 'Hospital').toList();
  List<DirectoryModel> get bloodBanks => _cachedEntries.where((element) => element.type == 'BloodBank').toList();
  List<DirectoryModel> get bookmarks => _cachedEntries.where((element) => element.isFavorite).toList();
  List<DonationHistoryModel> get donations => _cachedLogs;

  DirectoryProvider({required this.repository});

  Future<void> synchronizeDataEngine() async {
    _cachedEntries = await repository.fetchLocations();
    _cachedLogs = await repository.fetchHistoricalRecords();
    notifyListeners();
  }

  Future<void> switchFav(String targetId) async {
    await repository.inverseFavoriteStatus(targetId);
    await synchronizeDataEngine();
  }

  Future<void> postContribution(DonationHistoryModel item) async {
    await repository.insertDonationLog(item);
    await synchronizeDataEngine();
  }
}