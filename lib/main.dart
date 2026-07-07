import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

// Core Inclusions & Systems
import 'core/routes/app_routes.dart';
import 'core/network/dio_client.dart';
import 'core/services/local_storage_service.dart';
import 'core/services/notification_service.dart';

// Data Layers
import 'data/models/user_model.dart';
import 'data/models/directory_model.dart';
import 'data/models/donation_history_model.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/donor_repository_impl.dart';
import 'data/repositories/emergency_repository_impl.dart';
import 'data/repositories/directory_repository_impl.dart';

// State Providers
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/donor_provider.dart';
import 'presentation/providers/emergency_provider.dart';
import 'presentation/providers/directory_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Storage System Setups
  await Hive.initFlutter();

  // Dynamic Check Constraints Registration
  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(DirectoryModelAdapter());
  Hive.registerAdapter(DonationHistoryModelAdapter());

  final localStorageService = LocalStorageService();
  await localStorageService.init();

  final notificationService = NotificationService();
  await notificationService.initNotification();

  final dioClient = DioClient();

  // Framework Data Link Nodes Injection
  final authRepository = AuthRepositoryImpl(
    dioClient: dioClient,
    localStorageService: localStorageService,
  );
  final donorRepository = DonorRepositoryImpl();
  final emergencyRepository = EmergencyRepositoryImpl();
  final directoryRepository = DirectoryRepositoryImpl();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => AuthProvider(authRepository: authRepository),
        ),
        // FIXED NODE: Direct constructor binding to bypass build context injection rules
        ChangeNotifierProvider<DonorProvider>(
          create: (_) => DonorProvider(donorRepository: donorRepository),
        ),
        ChangeNotifierProvider<EmergencyProvider>(
          create: (_) => EmergencyProvider(emergencyRepository: emergencyRepository),
        ),
        ChangeNotifierProvider<DirectoryProvider>(
          create: (_) => DirectoryProvider(repository: directoryRepository),
        ),
      ],
      child: const SmartBloodNetworkApp(),
    ),
  );
}

class SmartBloodNetworkApp extends StatelessWidget {
  const SmartBloodNetworkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Blood Network',
      initialRoute: AppRoutes.login,
      onGenerateRoute: AppRoutes.generateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}