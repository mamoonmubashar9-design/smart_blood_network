import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/donor_profile_model.dart';
import '../../core/services/notification_service.dart';
import '../providers/donor_provider.dart';
import 'donor_dashboard_screen.dart';

class DonorRegistrationScreen extends StatefulWidget {
  const DonorRegistrationScreen({super.key});

  @override
  State<DonorRegistrationScreen> createState() => _DonorRegistrationScreenState();
}

class _DonorRegistrationScreenState extends State<DonorRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final List<String> _bloodGroups = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];
  final List<String> _genders = ['Male', 'Female', 'Other'];

  String? _selectedBloodGroup;
  String? _selectedGender;
  final _ageController = TextEditingController();
  final _cityController = TextEditingController();
  final _locationController = TextEditingController();
  final _contactController = TextEditingController();
  final _lastDonationController = TextEditingController(text: 'None');

  bool _isMedicallyEligible = true;

  @override
  void dispose() {
    _ageController.dispose();
    _cityController.dispose();
    _locationController.dispose();
    _contactController.dispose();
    _lastDonationController.dispose();
    super.dispose();
  }

  void _submitProfile() async {
    if (_formKey.currentState!.validate()) {
      final profile = DonorProfileModel(
        bloodGroup: _selectedBloodGroup!,
        age: int.parse(_ageController.text.trim()),
        gender: _selectedGender!,
        city: _cityController.text.trim(),
        currentLocation: _locationController.text.trim(),
        contactNumber: _contactController.text.trim(),
        lastDonationDate: _lastDonationController.text.trim(),
        isAvailable: true,
        isMedicallyEligible: _isMedicallyEligible,
      );

      final success = await Provider.of<DonorProvider>(context, listen: false).registerDonor(profile);

      if (success && mounted) {
        final notificationService = NotificationService();
        await notificationService.initNotification();
        await notificationService.showNotification(
          id: 101,
          title: "Donor Verification Matrix Active 🩸",
          body: "Your profile is registered. You are visible to emergency matches.",
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DonorDashboardScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final donorProvider = Provider.of<DonorProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Donor Grid Registration")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                value: _selectedBloodGroup,
                decoration: const InputDecoration(labelText: 'Blood Group', prefixIcon: Icon(Icons.opacity)),
                items: _bloodGroups.map((bg) => DropdownMenuItem(value: bg, child: Text(bg))).toList(),
                onChanged: (val) => setState(() => _selectedBloodGroup = val),
                validator: (val) => val == null ? "Select Blood Group" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _ageController,
                decoration: const InputDecoration(labelText: 'Age', prefixIcon: Icon(Icons.cake)),
                keyboardType: TextInputType.number,
                validator: (val) {
                  if (val == null || val.isEmpty) return "Age is required";
                  final ageInt = int.tryParse(val);
                  if (ageInt == null || ageInt < 17 || ageInt > 65) return "Age must be between 17 and 65";
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedGender,
                decoration: const InputDecoration(labelText: 'Gender', prefixIcon: Icon(Icons.wc)),
                items: _genders.map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
                onChanged: (val) => setState(() => _selectedGender = val),
                validator: (val) => val == null ? "Select Gender" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _cityController,
                decoration: const InputDecoration(labelText: 'City', prefixIcon: Icon(Icons.location_city)),
                validator: (val) => val == null || val.isEmpty ? "City is required" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(labelText: 'Current Location Coordinates / Address', prefixIcon: Icon(Icons.my_location)),
                validator: (val) => val == null || val.isEmpty ? "Current position mapping required" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contactController,
                decoration: const InputDecoration(labelText: 'Emergency Contact Number', prefixIcon: Icon(Icons.phone)),
                keyboardType: TextInputType.phone,
                validator: (val) => val == null || val.isEmpty ? "Contact path required" : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _lastDonationController,
                decoration: const InputDecoration(labelText: 'Last Donation Date (YYYY-MM-DD or None)', prefixIcon: Icon(Icons.calendar_today)),
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text("Declare Medical Eligibility"),
                subtitle: const Text("Confirm you have no active infectious criteria or systemic contraindications."),
                value: _isMedicallyEligible,
                onChanged: (val) => setState(() => _isMedicallyEligible = val),
                activeColor: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 24),
              donorProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(onPressed: _submitProfile, child: const Text("Initialize Grid Membership")),
            ],
          ),
        ),
      ),
    );
  }
}