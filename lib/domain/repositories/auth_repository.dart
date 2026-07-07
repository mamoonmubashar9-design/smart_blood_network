import '../../data/models/user_model.dart';

abstract class AuthRepository {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String fullName, String email, String password, String phoneNumber, String role);
  Future<void> logout();
  Future<void> forgotPassword(String email);
  Future<UserModel?> getSession();
  Future<UserModel> updateProfile(UserModel user);
}