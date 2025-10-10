import 'package:flutter/material.dart';
import '../models/element_card.dart';
import '../data/elements.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class Player {
  final String name;
  int score;
  Player({required this.name, this.score = 0});
}

class GameProvider extends ChangeNotifier {
  List<Player> players = [];
  int currentPlayerIdx = 0;
  List<ElementCard> bag = [];
  ElementCard? drawnBall;
  bool isGameOver = false;
  List<Map<String, dynamic>> history = [];

  void startNewGame(List<String> playerNames, {int balls = 50}) {
    players = playerNames.map((e) => Player(name: e)).toList();
    currentPlayerIdx = 0;
    bag = List<ElementCard>.from(elements.take(balls))..shuffle(Random());
    drawnBall = null;
    isGameOver = false;
    for (var p in players) { p.score = 0; }
    notifyListeners();
  }

  void drawBall() {
    if (bag.isNotEmpty) {
      drawnBall = bag.removeAt(0);
      notifyListeners();
    }
    if (bag.isEmpty) {
      isGameOver = true;
      saveGameResult();
      notifyListeners();
    }
  }

  void addScoreToCurrent() {
    players[currentPlayerIdx].score++;
    nextTurn();
  }

  void nextTurn() {
    currentPlayerIdx = (currentPlayerIdx + 1) % players.length;
    drawnBall = null;
    notifyListeners();
  }

  void saveGameResult() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> scores = prefs.getStringList('scores') ?? [];
    String game = "${DateTime.now().toIso8601String()}:" +
        players.map((p) => "${p.name}=${p.score}").join(',');
    scores.add(game);
    await prefs.setStringList('scores', scores);
  }

  Future<List<Map<String, dynamic>>> getGameHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> scores = prefs.getStringList('scores') ?? [];
    return scores.map((s) {
      final parts = s.split(':');
      final dt = parts[0];
      final plist = parts[1].split(',');
      Map<String, dynamic> pm = {};
      for (var p in plist) {
        final seg = p.split('=');
        pm[seg[0]] = int.parse(seg[1]);
      }
      return {'date': dt, 'players': pm};
    }).toList();
  }

  void reset() {
    players.clear();
    bag.clear();
    drawnBall = null;
    isGameOver = false;
    currentPlayerIdx = 0;
    notifyListeners();
  }
}
