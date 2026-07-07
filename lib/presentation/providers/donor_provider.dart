import 'package:flutter/material.dart';
import '../../data/models/donor_profile_model.dart';
import '../../domain/repositories/donor_repository.dart';

class DonorProvider extends ChangeNotifier {
  final DonorRepository donorRepository;

  DonorProfileModel? _donorProfile;
  bool _isLoading = false;
  String? _errorMessage;

  DonorProfileModel? get donorProfile => _donorProfile;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  DonorProvider({required this.donorRepository}) {
    loadDonorProfile();
  }

  Future<void> loadDonorProfile() async {
    _isLoading = true;
    notifyListeners();
    try {
      _donorProfile = await donorRepository.getDonorProfile();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> registerDonor(DonorProfileModel profile) async {
    _isLoading = true;
    notifyListeners();
    try {
      await donorRepository.registerDonorProfile(profile);
      _donorProfile = profile;
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleAvailability(bool status) async {
    if (_donorProfile != null) {
      try {
        await donorRepository.updateAvailabilityStatus(status);
        _donorProfile = DonorProfileModel(
          bloodGroup: _donorProfile!.bloodGroup,
          age: _donorProfile!.age,
          gender: _donorProfile!.gender,
          city: _donorProfile!.city,
          currentLocation: _donorProfile!.currentLocation,
          contactNumber: _donorProfile!.contactNumber,
          lastDonationDate: _donorProfile!.lastDonationDate,
          isAvailable: status,
          isMedicallyEligible: _donorProfile!.isMedicallyEligible,
        );
        notifyListeners();
      } catch (e) {
        _errorMessage = e.toString();
        notifyListeners();
      }
    }
  }
}