import 'package:hive/hive.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';
import '../../core/network/dio_client.dart';
import '../../core/services/local_storage_service.dart';
import '../../core/errors/failures.dart';
import './api_repository.dart';

class AuthRepositoryImpl extends ApiRepository implements AuthRepository {
  final DioClient dioClient;
  final LocalStorageService localStorageService;
  final String _userBoxName = 'users_box';

  // FIXED: Added super call to cleanly initialize the parent ApiRepository framework structure
  AuthRepositoryImpl({
    required this.dioClient,
    required this.localStorageService,
  }) : super(client: dioClient) {
    _seedTestingUsers();
  }

  // Pre-populates accounts into data engine to verify routing roles instantly
  void _seedTestingUsers() async {
    final box = await Hive.openBox<UserModel>(_userBoxName);
    if (box.isEmpty) {
      await box.addAll([
        UserModel(id: 'u1', fullName: 'System Super Admin', email: 'admin@gmail.com', phoneNumber: '+923001', role: 'Admin', password: 'password123'),
        UserModel(id: 'u2', fullName: 'Mayo Regional Hospital', email: 'hospital@gmail.com', phoneNumber: '+923002', role: 'Hospital', password: 'password123'),
        UserModel(id: 'u3', fullName: 'Active Blood Donor Node', email: 'donor@gmail.com', phoneNumber: '+923003', role: 'Donor', password: 'password123'),
        UserModel(id: 'u4', fullName: 'Patient Client Interface', email: 'patient@gmail.com', phoneNumber: '+923004', role: 'Patient', password: 'password123'),
      ]);
    }
  }

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final box = await Hive.openBox<UserModel>(_userBoxName);

      // REAL VALIDATION: Checks if database matches password and email schema precisely
      final targetUser = box.values.firstWhere(
            (u) => u.email.trim().toLowerCase() == email.trim().toLowerCase() && u.password == password,
        orElse: () => throw AuthFailure("Account credential lookup mismatch. Unregistered Entry."),
      );

      await localStorageService.saveToken("jwt_secure_token_${targetUser.role}");
      await localStorageService.saveUserData(targetUser.toJson());
      return targetUser;
    } catch (e) {
      throw AuthFailure(e is AuthFailure ? e.message : handleError(e));
    }
  }

  @override
  Future<UserModel> register(String fullName, String email, String password, String phoneNumber, String role) async {
    try {
      final box = await Hive.openBox<UserModel>(_userBoxName);

      final duplicate = box.values.any((u) => u.email.toLowerCase() == email.toLowerCase());
      if (duplicate) throw AuthFailure("Email target already assigned to existing node.");

      final newUser = UserModel(
        id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
        fullName: fullName,
        email: email,
        phoneNumber: phoneNumber,
        role: role,
        password: password,
      );

      await box.add(newUser);
      await localStorageService.saveToken("jwt_secure_token_${newUser.role}");
      await localStorageService.saveUserData(newUser.toJson());
      return newUser;
    } catch (e) {
      throw AuthFailure(e is AuthFailure ? e.message : handleError(e));
    }
  }

  @override
  Future<void> logout() async {
    await localStorageService.clearAuthSession();
  }

  @override
  Future<void> forgotPassword(String email) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      final box = await Hive.openBox<UserModel>(_userBoxName);

      final userExists = box.values.any(
              (u) => u.email.trim().toLowerCase() == email.trim().toLowerCase()
      );

      if (!userExists) {
        throw AuthFailure("This email node is not registered in the system network arrays.");
      }
    } catch (e) {
      throw AuthFailure(e is AuthFailure ? e.message : handleError(e));
    }
  }

  @override
  Future<UserModel?> getSession() async {
    final cachedUser = localStorageService.getUserData();
    if (cachedUser != null) {
      final Map<String, dynamic> convertedMap = cachedUser.map((k, v) => MapEntry(k.toString(), v));
      return UserModel.fromJson(convertedMap);
    }
    return null;
  }

  @override
  Future<UserModel> updateProfile(UserModel user) async {
    try {
      final box = await Hive.openBox<UserModel>(_userBoxName);

      // Local database query synchronization logic
      final key = box.values.toList().indexWhere((u) => u.id == user.id);
      if (key != -1) {
        await box.putAt(key, user);
      } else {
        await box.add(user);
      }

      await localStorageService.saveUserData(user.toJson());
      return user;
    } catch (e) {
      throw AuthFailure(handleError(e));
    }
  }
}