import 'package:hive/hive.dart';
import 'dart:math';
import '../../domain/repositories/emergency_repository.dart';
import '../models/blood_request_model.dart';
import '../models/donor_profile_model.dart';

class EmergencyRepositoryImpl implements EmergencyRepository {
  final String _requestBoxName = 'emergency_requests_box';
  final String _donorBoxName = 'donor_profile_box';

  @override
  Future<void> createEmergencyRequest(BloodRequestModel request) async {
    final box = await Hive.openBox<BloodRequestModel>(_requestBoxName);
    await box.put(request.id, request);
  }

  @override
  Future<List<BloodRequestModel>> getAllEmergencyRequests() async {
    final box = await Hive.openBox<BloodRequestModel>(_requestBoxName);
    return box.values.toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<List<DonorProfileModel>> searchNearbyDonors({
    required String bloodGroup,
    required double radiusInKm,
    required double userLat,
    required double userLng,
  }) async {
    final box = await Hive.openBox<DonorProfileModel>(_donorBoxName);
    List<DonorProfileModel> allDonors = box.values.toList();

    // Filter by blood group, status, and distance (Haversine formula)
    return allDonors.where((donor) {
      if (donor.bloodGroup != bloodGroup || !donor.isAvailable) return false;

      double distance = _calculateDistance(userLat, userLng, 33.6844, 73.0479);
      return distance <= radiusInKm;
    }).toList();
  }

  double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    var p = 0.017453292519943295;
    var c = cos;
    var a = 0.5 - c((lat2 - lat1) * p)/2 +
        c(lat1 * p) * c(lat2 * p) *
            (1 - c((lon2 - lon1) * p))/2;
    return 12742 * asin(sqrt(a)); // 2 * R; R = 6371 km
  }
}