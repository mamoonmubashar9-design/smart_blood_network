import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/repositories/donor_repository.dart';
import '../models/donor_profile_model.dart';

class DonorRepositoryImpl implements DonorRepository {
  static const String donorBoxName = 'donor_profile_box';
  static const String profileKey = 'current_donor_profile';

  Future<Box> _getBox() async {
    return await Hive.openBox(donorBoxName);
  }

  @override
  Future<void> registerDonorProfile(DonorProfileModel profile) async {
    final box = await _getBox();
    await box.put(profileKey, profile.toJson());
  }

  @override
  Future<DonorProfileModel?> getDonorProfile() async {
    final box = await _getBox();
    final data = box.get(profileKey);
    if (data != null) {
      final Map<String, dynamic> profileMap = Map<String, dynamic>.from(data);
      return DonorProfileModel.fromJson(profileMap);
    }
    return null;
  }

  @override
  Future<void> updateAvailabilityStatus(bool status) async {
    final box = await _getBox();
    final data = box.get(profileKey);
    if (data != null) {
      final Map<String, dynamic> profileMap = Map<String, dynamic>.from(data);
      profileMap['isAvailable'] = status;
      await box.put(profileKey, profileMap);
    }
  }
}