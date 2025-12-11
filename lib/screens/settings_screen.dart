import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  static const routeName = '/settings';
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Screen Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('App Theme', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            _buildRadioTile("System Default", ThemeMode.system, themeProvider),
            _buildRadioTile("Light Mode", ThemeMode.light, themeProvider),
            _buildRadioTile("Dark Mode", ThemeMode.dark, themeProvider),
          ],
        ),
      ),
    );
  }

  Widget _buildRadioTile(String title, ThemeMode value, ThemeProvider provider) {
    return RadioListTile<ThemeMode>(
      title: Text(title),
      value: value,
      groupValue: provider.themeMode,
      onChanged: (val) => provider.setTheme(val!),
    );
  }
}