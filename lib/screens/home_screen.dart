import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../l10n/app_localizations.dart';
import 'settings_screen.dart';
import 'game_setup_screen.dart';
import 'draw_bag_screen.dart';
import 'scoreboard_screen.dart';
import 'help_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.translate('app_title')),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpScreen())),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text(loc.translate('start_game')),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GameSetupScreen())),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              child: Text(loc.translate('draw_bag_button')),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DrawBagScreen())),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              child: Text(loc.translate('scoreboard')),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ScoreboardScreen())),
            ),
          ],
        ),
      ),
    );
  }
}
