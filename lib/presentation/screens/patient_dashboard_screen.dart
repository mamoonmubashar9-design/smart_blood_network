import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/routes/app_routes.dart';
import '../providers/auth_provider.dart';

class PatientDashboardScreen extends StatelessWidget {
  const PatientDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Patient Portal Dashboard"), // Title fixed
        backgroundColor: Colors.red.shade800,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await Provider.of<AuthProvider>(context, listen: false).logout();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, AppRoutes.login);
              }
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
                "Welcome to Patient Services",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _buildDashboardTile(context, "Hospital Directory", Icons.local_hospital, Colors.red, () {
                  Navigator.pushNamed(context, AppRoutes.hospitalDirectory);
                }),
                _buildDashboardTile(context, "Blood Bank Nodes", Icons.opacity, Colors.orange, () {
                  Navigator.pushNamed(context, AppRoutes.bloodBankScreen);
                }),
                _buildDashboardTile(context, "My Request History", Icons.history, Colors.blue, () {
                  Navigator.pushNamed(context, AppRoutes.donationHistory);
                }),
                _buildDashboardTile(context, "Saved Favorites", Icons.favorite, Colors.pink, () {
                  Navigator.pushNamed(context, AppRoutes.favoritesScreen);
                }),
                _buildDashboardTile(context, "Spatial Search Map", Icons.map, Colors.green, () {
                  Navigator.pushNamed(context, AppRoutes.mapScreen);
                }),
                _buildDashboardTile(context, "Settings Panel", Icons.settings, Colors.blueGrey, () {
                  Navigator.pushNamed(context, AppRoutes.settingsScreen);
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardTile(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 10),
            Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}