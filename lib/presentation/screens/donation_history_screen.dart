import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/directory_provider.dart';

class DonationHistoryScreen extends StatelessWidget {
  const DonationHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DirectoryProvider>(context)..synchronizeDataEngine();
    return Scaffold(
      appBar: AppBar(title: const Text("Donation Journal"), backgroundColor: Colors.red.shade800),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            color: Colors.red.shade50,
            child: Column(
              children: [
                Text("Total Dispatches: ${provider.donations.length}", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.red)),
                const SizedBox(height: 6),
                const Text("Next Valid Safe Target Date: Eligible to Volunteer Now ✅", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: provider.donations.length,
              itemBuilder: (context, index) {
                final log = provider.donations[index];
                return ListTile(
                  leading: const Icon(Icons.check_circle, color: Colors.green),
                  title: Text("${log.unitsDonated} Unit(s) Blood Provided"),
                  subtitle: Text("Location: ${log.locationName}"),
                  trailing: Text(log.donationDate.toString().split(' ')[0], style: const TextStyle(color: Colors.grey)),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}