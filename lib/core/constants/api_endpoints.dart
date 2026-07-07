class ApiEndpoints {
  // Production-ready environment parameters array configuration
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.smartbloodnetwork.org/v1',
  );

  static const String login = '$baseUrl/auth/login';
  static const String register = '$baseUrl/auth/register';
  static const String resetPassword = '$baseUrl/auth/reset-password';
  static const String donorProfile = '$baseUrl/donors/profile';
  static const String emergencyRequests = '$baseUrl/emergencies/active';
}