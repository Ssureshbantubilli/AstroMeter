import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './favorability_provider_class.dart';

export './favorability_provider_class.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late String _selectedLanguage;
  late String _selectedTheme;

  final List<String> _languages = ['English', 'Telugu', 'Marathi'];
  final List<String> _themes = ['Dark', 'Soft'];

  @override
  void initState() {
    super.initState();
    _selectedLanguage = 'English';
    _selectedTheme = 'Dark';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Language',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButton<String>(
              value: _selectedLanguage,
              isExpanded: true,
              items: _languages.map((String lang) {
                return DropdownMenuItem<String>(
                  value: lang,
                  child: Text(lang),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    _selectedLanguage = newValue;
                  });
                }
              },
            ),
            const SizedBox(height: 24),
            const Text(
              'Theme',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            DropdownButton<String>(
              value: _selectedTheme,
              isExpanded: true,
              items: _themes.map((String theme) {
                return DropdownMenuItem<String>(
                  value: theme,
                  child: Text(theme),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    _selectedTheme = newValue;
                  });
                }
              },
            ),
            const SizedBox(height: 32),
            const Divider(),
            const SizedBox(height: 16),
            const Text(
              'Birth Details',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Consumer<FavorabilityProvider>(
              builder: (context, provider, _) {
                if (provider.userData == null) {
                  return const Text('No birth data available');
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Rasi: ${provider.userData!.rasi}'),
                    const SizedBox(height: 8),
                    Text('Nakshatra: ${provider.userData!.nakshatra}'),
                    const SizedBox(height: 8),
                    Text('DOB: ${provider.userData!.dob.toString().split(' ')[0]}'),
                    const SizedBox(height: 8),
                    Text('Location: ${provider.userData!.location}'),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
