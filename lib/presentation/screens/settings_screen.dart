import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _alerts = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Preferences & Core Options"), backgroundColor: Colors.red.shade800),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          SwitchListTile(
            title: const Text("Push Matrix Emergency Audio Alerts"),
            value: _alerts,
            onChanged: (v) => setState(() => _alerts = v),
          ),
          SwitchListTile(
            title: const Text("Force Local Interface Dark Mode"),
            value: _darkMode,
            onChanged: (v) => setState(() => _darkMode = v),
          ),
          const ListTile(
            title: Text("Privacy Parameters Settings"),
            trailing: Icon(Icons.chevron_right),
          ),
          const ListTile(
            title: Text("Language Selection Interface"),
            subtitle: Text("English (Default Terminal)"),
          ),
        ],
      ),
    );
  }
}