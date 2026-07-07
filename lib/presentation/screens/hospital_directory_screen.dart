import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/directory_provider.dart';

class HospitalDirectoryScreen extends StatelessWidget {
  const HospitalDirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DirectoryProvider>(context)..synchronizeDataEngine();
    return Scaffold(
      appBar: AppBar(title: const Text("Nearby Medical Directories"), backgroundColor: Colors.red.shade800),
      body: provider.hospitals.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: provider.hospitals.length,
        itemBuilder: (context, index) {
          final hospital = provider.hospitals[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: ListTile(
              leading: const CircleAvatar(backgroundColor: Colors.redAccent, child: Icon(Icons.local_hospital, color: Colors.white)),
              title: Text(hospital.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Hotline: ${hospital.contact}\nCoordinates: [${hospital.latitude}, ${hospital.longitude}]"),
              isThreeLine: true,
              trailing: IconButton(
                icon: Icon(hospital.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                onPressed: () => provider.switchFav(hospital.id),
              ),
            ),
          );
        },
      ),
    );
  }
}