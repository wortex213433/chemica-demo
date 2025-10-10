import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../l10n/app_localizations.dart';
import '../widgets/element_card_widget.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({Key? key}) : super(key: key);

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _guessController = TextEditingController();
  bool? guessResult; // null = bekle, true = doğru, false = yanlış
  late AnimationController _bellController;

  @override
  void initState() {
    super.initState();
    _bellController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
      lowerBound: 0.7,
      upperBound: 1.2,
    );
  }

  @override
  void dispose() {
    _guessController.dispose();
    _bellController.dispose();
    super.dispose();
  }

  void handleGuess(GameProvider game, BuildContext context) {
    final element = game.drawnBall;
    if (element == null) return;
    final input = _guessController.text.trim().toLowerCase();
    final correct = (input == element.nameEn.toLowerCase() ||
        input == element.nameTr.toLowerCase());
    setState(() {
      guessResult = correct;
    });
    _bellController.forward(from: 0.7);
    Future.delayed(const Duration(milliseconds: 900), () {
      if (correct) {
        game.addScoreToCurrent();
      } else {
        game.returnBallToBag();
      }
      _guessController.clear();
      setState(() {
        guessResult = null;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Consumer<GameProvider>(
      builder: (context, game, _) {
        final element = game.drawnBall;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Chemica - wortex213433'),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "${loc.translate('player')} ${game.currentPlayerName}",
                  style: Theme.of(context).textTheme.headline5,
                ),
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: () {
                    if (element == null && !game.isGameOver) game.drawBall();
                  },
                  child: element != null
                      ? ElementCardWidget(element: element)
                      : Icon(Icons.casino, size: 100, color: Colors.amber),
                ),
                const SizedBox(height: 18),
                if (element != null) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: TextField(
                      controller: _guessController,
                      decoration: InputDecoration(
                        labelText: loc.translate('guess_element'),
                        border: OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.clear),
                          onPressed: () => _guessController.clear(),
                        ),
                      ),
                      enabled: guessResult == null,
                      onSubmitted: (_) => handleGuess(game, context),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ScaleTransition(
                    scale: _bellController,
                    child: ElevatedButton.icon(
                      icon: Icon(Icons.notifications_active, color: Colors.yellow[700]),
                      label: Text(loc.translate('ring_bell')),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: guessResult == null
                            ? Colors.blue
                            : guessResult == true
                                ? Colors.green
                                : Colors.red,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(160, 48),
                      ),
                      onPressed: guessResult == null
                          ? () => handleGuess(game, context)
                          : null,
                    ),
                  ),
                  if (guessResult != null)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        guessResult == true
                            ? loc.translate('correct_answer')
                            : loc.translate('wrong_answer'),
                        style: TextStyle(
                          color: guessResult == true ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                ] else if (!game.isGameOver) ...[
                  Text(
                    loc.translate('draw_ball_prompt'),
                    style: const TextStyle(fontSize: 18),
                  ),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.casino),
                    label: Text(loc.translate('draw_ball')),
                    onPressed: game.drawBall,
                  ),
                ],
                if (game.isGameOver) ...[
                  const SizedBox(height: 20),
                  Text(
                    loc.translate('game_over'),
                    style: const TextStyle(fontSize: 24, color: Colors.deepPurple),
                  ),
                  ElevatedButton(
                    onPressed: () => game.restart(),
                    child: Text(loc.translate('restart_game')),
                  ),
                ],
                const SizedBox(height: 40),
                Text(loc.translate('scoreboard')),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final p in game.players)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Chip(
                          label: Text('${p.name}: ${p.score}'),
                          backgroundColor: Colors.amber[200],
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
