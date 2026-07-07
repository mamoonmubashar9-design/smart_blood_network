import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/directory_provider.dart';

class BloodBankScreen extends StatelessWidget {
  const BloodBankScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DirectoryProvider>(context)..synchronizeDataEngine();
    return Scaffold(
      appBar: AppBar(title: const Text("Regional Blood Banks"), backgroundColor: Colors.red.shade800),
      body: ListView.builder(
        itemCount: provider.bloodBanks.length,
        itemBuilder: (context, index) {
          final bank = provider.bloodBanks[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: ListTile(
              leading: const CircleAvatar(backgroundColor: Colors.orange, child: Icon(Icons.bloodtype, color: Colors.white)),
              title: Text(bank.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Contact lines: ${bank.contact}"),
              trailing: IconButton(
                icon: Icon(bank.isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                onPressed: () => provider.switchFav(bank.id),
              ),
            ),
          );
        },
      ),
    );
  }
}