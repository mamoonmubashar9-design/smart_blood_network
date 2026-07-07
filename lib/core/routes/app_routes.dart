import 'package:flutter/material.dart';
import '../../presentation/screens/login_screen.dart';
import '../../presentation/screens/register_screen.dart';
import '../../presentation/screens/donor_dashboard_screen.dart';
import '../../presentation/screens/patient_dashboard_screen.dart';
import '../../presentation/screens/hospital_dashboard_screen.dart';
import '../../presentation/screens/hospital_directory_screen.dart';
import '../../presentation/screens/blood_bank_screen.dart';
import '../../presentation/screens/donation_history_screen.dart';
import '../../presentation/screens/favorites_screen.dart';
import '../../presentation/screens/settings_screen.dart';
import '../../presentation/screens/admin_dashboard_screen.dart';
import '../../presentation/screens/spatial_map_screen.dart';
// IMPORTANT: Apni forgot password screen file ka sahi path yahan check kar lein agar different ho
import '../../presentation/screens/forgot_password_screen.dart';

class AppRoutes {
  static const String login = '/';
  static const String register = '/register';
  static const String donorDashboard = '/donor-dashboard';
  static const String patientDashboard = '/patient-dashboard';
  static const String hospitalDashboard = '/hospital-dashboard';
  static const String hospitalDirectory = '/hospital-directory';
  static const String bloodBankScreen = '/blood-bank';
  static const String donationHistory = '/donation-history';
  static const String favoritesScreen = '/favorites';
  static const String settingsScreen = '/settings';
  static const String adminDashboard = '/admin-dashboard';
  static const String mapScreen = '/map-screen';
  // FIXED NODE: Added missing forgot password string identifier
  static const String forgotPassword = '/forgot-password';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case donorDashboard:
        return MaterialPageRoute(builder: (_) => const DonorDashboardScreen());
      case patientDashboard:
        return MaterialPageRoute(builder: (_) => const PatientDashboardScreen());
      case hospitalDashboard:
        return MaterialPageRoute(builder: (_) => const HospitalDashboardScreen());
      case hospitalDirectory:
        return MaterialPageRoute(builder: (_) => const HospitalDirectoryScreen());
      case bloodBankScreen:
        return MaterialPageRoute(builder: (_) => const BloodBankScreen());
      case donationHistory:
        return MaterialPageRoute(builder: (_) => const DonationHistoryScreen());
      case favoritesScreen:
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());
      case settingsScreen:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case adminDashboard:
        return MaterialPageRoute(builder: (_) => const AdminDashboardScreen());
      case mapScreen:
        return MaterialPageRoute(builder: (_) => const SpatialMapScreen());

    // FIXED CASE: Mapped route case link to navigation engine
      case forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());

      default:
        return MaterialPageRoute(builder: (_) => const Scaffold(body: Center(child: Text('Route Path Fault Detected'))));
    }
  }
}