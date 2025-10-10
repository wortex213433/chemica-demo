import 'package:flutter/material.dart';
import 'settings_screen.dart';
import 'game_screen.dart';
import 'draw_bag_screen.dart';
import '../l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  final Function(ThemeMode) onThemeChanged;
  final Function(Locale) onLocaleChanged;
  final ThemeMode themeMode;
  final Locale locale;

  const HomeScreen({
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
      appBar: AppBar(
        title: Text(loc.translate('app_title')),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(
                builder: (_) => SettingsScreen(
                  onThemeChanged: onThemeChanged,
                  onLocaleChanged: onLocaleChanged,
                  themeMode: themeMode,
                  locale: locale,
                ),
              ));
            },
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text(loc.translate('play')),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => GameScreen(),
                ));
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: Text(loc.translate('draw_bag_button')),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => DrawBagScreen(),
                ));
              },
            ),
          ],
        ),
      ),
    );
  }
}
