import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/notification_service.dart';
import '../providers/auth_provider.dart';
import '../providers/donor_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();

  final List<String> _roles = ['Donor', 'Patient', 'Hospital', 'Admin'];
  String? _selectedRole;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);

      final success = await authProvider.register(
        _nameController.text.trim(),
        _emailController.text.trim(),
        _passwordController.text.trim(),
        _phoneController.text.trim(),
        _selectedRole!,
      );

      if (success && mounted) {
        final notificationService = NotificationService();
        await notificationService.initNotification();
        await notificationService.showNotification(
          id: 2,
          title: "Registration Complete! 🎉",
          body: "Account successfully created as $_selectedRole",
        );

        // BULLETPROOF CASE-INSENSITIVE ROUTING MATRIX
        String rawRole = authProvider.currentUser?.role ?? _selectedRole ?? 'Patient';
        String userRole = rawRole.trim().toUpperCase();

        if (mounted) {
          if (userRole == 'ADMIN') {
            Navigator.pushReplacementNamed(context, AppRoutes.adminDashboard);
          } else if (userRole == 'HOSPITAL') {
            Navigator.pushReplacementNamed(context, AppRoutes.hospitalDashboard);
          } else if (userRole == 'DONOR') {
            final donorProvider = Provider.of<DonorProvider>(context, listen: false);
            await donorProvider.loadDonorProfile();
            if (mounted) {
              Navigator.pushReplacementNamed(context, AppRoutes.donorDashboard);
            }
          } else {
            Navigator.pushReplacementNamed(context, AppRoutes.patientDashboard);
          }
        }
      } else if (mounted) {
        final err = authProvider.errorMessage ?? "Registration Failed";
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(err),
            backgroundColor: Colors.red.shade900,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.register),
        backgroundColor: Colors.red.shade800,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                  validator: (val) => val == null || val.isEmpty ? AppStrings.nameRequired : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email Address',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  validator: (val) {
                    if (val == null || val.isEmpty) return AppStrings.emailRequired;
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(val)) return AppStrings.invalidEmail;
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  decoration: const InputDecoration(
                    labelText: 'Password Access Key',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(),
                  ),
                  obscureText: true,
                  validator: (val) => val == null || val.isEmpty ? AppStrings.passwordRequired : (val.length < 6 ? AppStrings.passwordTooShort : null),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    prefixIcon: Icon(Icons.phone),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (val) => val == null || val.isEmpty ? AppStrings.phoneRequired : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedRole,
                  decoration: const InputDecoration(
                    labelText: 'Select Account Role Type',
                    prefixIcon: Icon(Icons.assignment_ind),
                    border: OutlineInputBorder(),
                  ),
                  items: _roles.map((role) => DropdownMenuItem(value: role, child: Text(role))).toList(),
                  onChanged: (value) => setState(() => _selectedRole = value),
                  validator: (val) => val == null ? AppStrings.roleRequired : null,
                ),
                const SizedBox(height: 24),
                authProvider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade800,
                    padding: const EdgeInsets.all(14),
                  ),
                  child: const Text(
                    "FINALIZE REGISTRATION DATA",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}