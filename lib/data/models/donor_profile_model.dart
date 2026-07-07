class DonorProfileModel {
  final String bloodGroup;
  final int age;
  final String gender;
  final String city;
  final String currentLocation;
  final String contactNumber;
  final String lastDonationDate; // Format: YYYY-MM-DD or 'None'
  final bool isAvailable;
  final bool isMedicallyEligible;

  DonorProfileModel({
    required this.bloodGroup,
    required this.age,
    required this.gender,
    required this.city,
    required this.currentLocation,
    required this.contactNumber,
    required this.lastDonationDate,
    required this.isAvailable,
    required this.isMedicallyEligible,
  });

  factory DonorProfileModel.fromJson(Map<String, dynamic> json) {
    return DonorProfileModel(
      bloodGroup: json['bloodGroup'] ?? '',
      age: json['age'] ?? 0,
      gender: json['gender'] ?? '',
      city: json['city'] ?? '',
      currentLocation: json['currentLocation'] ?? '',
      contactNumber: json['contactNumber'] ?? '',
      lastDonationDate: json['lastDonationDate'] ?? 'None',
      isAvailable: json['isAvailable'] ?? true,
      isMedicallyEligible: json['isMedicallyEligible'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bloodGroup': bloodGroup,
      'age': age,
      'gender': gender,
      'city': city,
      'currentLocation': currentLocation,
      'contactNumber': contactNumber,
      'lastDonationDate': lastDonationDate,
      'isAvailable': isAvailable,
      'isMedicallyEligible': isMedicallyEligible,
    };
  }
}