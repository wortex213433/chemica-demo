import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class SettingsScreen extends StatelessWidget {
  final Function(ThemeMode) onThemeChanged;
  final Function(Locale) onLocaleChanged;
  final ThemeMode themeMode;
  final Locale locale;

  const SettingsScreen({
    required this.onThemeChanged,
    required this.onLocaleChanged,
    required this.themeMode,
    required this.locale,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(loc.translate('settings'))),
      body: Column(
        children: [
          ListTile(
            title: Text(loc.translate('theme')),
            trailing: DropdownButton<ThemeMode>(
              value: themeMode,
              items: [
                DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
                DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
                DropdownMenuItem(value: ThemeMode.system, child: Text('System')),
              ],
              onChanged: (value) => onThemeChanged(value!),
            ),
          ),
          ListTile(
            title: Text(loc.translate('language')),
            trailing: DropdownButton<Locale>(
              value: locale,
              items: [
                DropdownMenuItem(value: const Locale('en'), child: const Text('English')),
                DropdownMenuItem(value: const Locale('tr'), child: const Text('Türkçe')),
              ],
              onChanged: (value) => onLocaleChanged(value!),
            ),
          ),
        ],
      ),
    );
  }
}
