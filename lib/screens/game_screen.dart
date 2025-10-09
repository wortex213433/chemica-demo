import 'package:flutter/material.dart';
import '../data/elements.dart';
import '../widgets/element_card_widget.dart';
import '../l10n/app_localizations.dart';

class GameScreen extends StatefulWidget {
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int player1Score = 0;
  int player2Score = 0;
  int currentPlayer = 1;
  int cardIndex = 0;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final element = elements[cardIndex % elements.length];

    return Scaffold(
      appBar: AppBar(title: Text('${loc.translate('app_title')} - ${loc.translate('play')}')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('${loc.translate('player')} $currentPlayer', style: Theme.of(context).textTheme.headline6),
          const SizedBox(height: 20),
          ElementCardWidget(element: element),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                child: Text(loc.translate('correct')),
                onPressed: () {
                  setState(() {
                    if (currentPlayer == 1) player1Score++; else player2Score++;
                    nextTurn();
                  });
                },
              ),
              ElevatedButton(
                child: Text(loc.translate('pass')),
                onPressed: () {
                  setState(() {
                    nextTurn();
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 40),
          Text(loc.translate('score')),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('P1: $player1Score', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 32),
              Text('P2: $player2Score', style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }

  void nextTurn() {
    cardIndex++;
    currentPlayer = currentPlayer == 1 ? 2 : 1;
  }
}
