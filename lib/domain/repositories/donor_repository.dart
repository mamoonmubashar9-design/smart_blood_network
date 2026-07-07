import '../../data/models/donor_profile_model.dart';

abstract class DonorRepository {
  Future<void> registerDonorProfile(DonorProfileModel profile);
  Future<DonorProfileModel?> getDonorProfile();
  Future<void> updateAvailabilityStatus(bool status);
}