import 'package:flutter/material.dart';
import '../../data/models/blood_request_model.dart';
import '../../data/models/donor_profile_model.dart';
import '../../domain/repositories/emergency_repository.dart';

class EmergencyProvider with ChangeNotifier {
  final EmergencyRepository emergencyRepository;

  List<BloodRequestModel> _requests = [];
  List<DonorProfileModel> _filteredDonors = [];
  bool _isLoading = false;

  List<BloodRequestModel> get requests => _requests;
  List<DonorProfileModel> get filteredDonors => _filteredDonors;
  bool get isLoading => _isLoading;

  EmergencyProvider({required this.emergencyRepository});

  Future<void> createRequest(BloodRequestModel request) async {
    _isLoading = true;
    notifyListeners();
    try {
      await emergencyRepository.createEmergencyRequest(request);
      await loadAllRequests();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAllRequests() async {
    _requests = await emergencyRepository.getAllEmergencyRequests();
    notifyListeners();
  }

  Future<void> searchDonors({
    required String bloodGroup,
    required double radius,
    required double lat,
    required double lng,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      _filteredDonors = await emergencyRepository.searchNearbyDonors(
        bloodGroup: bloodGroup,
        radiusInKm: radius,
        userLat: lat,
        userLng: lng,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}