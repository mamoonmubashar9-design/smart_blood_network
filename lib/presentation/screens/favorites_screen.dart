import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/directory_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DirectoryProvider>(context)..synchronizeDataEngine();
    return Scaffold(
      appBar: AppBar(title: const Text("Saved Stations"), backgroundColor: Colors.red.shade800),
      body: provider.bookmarks.isEmpty
          ? const Center(child: Text("No locations saved in configurations yet."))
          : ListView.builder(
        itemCount: provider.bookmarks.length,
        itemBuilder: (context, index) {
          final item = provider.bookmarks[index];
          return ListTile(
            leading: Icon(Icons.star, color: Colors.yellow.shade800),
            title: Text(item.name),
            subtitle: Text("Type: ${item.type}"),
            trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.grey), onPressed: () => provider.switchFav(item.id)),
          );
        },
      ),
    );
  }
}