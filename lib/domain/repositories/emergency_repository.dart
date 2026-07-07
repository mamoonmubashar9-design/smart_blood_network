import '../../data/models/blood_request_model.dart';
import '../../data/models/donor_profile_model.dart';

abstract class EmergencyRepository {
  Future<void> createEmergencyRequest(BloodRequestModel request);
  Future<List<BloodRequestModel>> getAllEmergencyRequests();
  Future<List<DonorProfileModel>> searchNearbyDonors({
    required String bloodGroup,
    required double radiusInKm,
    required double userLat,
    required double userLng,
  });
}