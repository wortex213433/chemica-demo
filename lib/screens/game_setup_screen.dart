import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../l10n/app_localizations.dart';
import 'game_screen.dart';

class GameSetupScreen extends StatefulWidget {
  const GameSetupScreen({super.key});
  @override
  State<GameSetupScreen> createState() => _GameSetupScreenState();
}

class _GameSetupScreenState extends State<GameSetupScreen> {
  int playerCount = 2;
  final List<TextEditingController> controllers = [TextEditingController(), TextEditingController()];
  int balls = 50;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(loc.translate('setup_game'))),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(loc.translate('player_count')),
            DropdownButton<int>(
              value: playerCount,
              items: [2, 3, 4].map((e) => DropdownMenuItem(value: e, child: Text('$e'))).toList(),
              onChanged: (v) {
                setState(() {
                  playerCount = v!;
                  while (controllers.length < playerCount) {
                    controllers.add(TextEditingController());
                  }
                });
              },
            ),
            for (int i = 0; i < playerCount; i++)
              TextField(
                controller: controllers[i],
                decoration: InputDecoration(labelText: "${loc.translate('player')} ${i + 1}"),
              ),
            const SizedBox(height: 16),
            Text(loc.translate('number_of_balls')),
            Slider(
              value: balls.toDouble(),
              min: 10,
              max: 50,
              divisions: 40,
              label: balls.toString(),
              onChanged: (v) => setState(() => balls = v.toInt()),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final names = controllers.take(playerCount).map((c) => c.text.isEmpty ? "P${controllers.indexOf(c) + 1}" : c.text).toList();
                Provider.of<GameProvider>(context, listen: false).startNewGame(names, balls: balls);
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const GameScreen()));
              },
              child: Text(loc.translate('start')),
            ),
          ],
        ),
      ),
    );
  }
}
