// ... diğer kodlar ...
void returnBallToBag() {
  if (drawnBall != null) {
    bag.add(drawnBall!);
    bag.shuffle();
    drawnBall = null;
    notifyListeners();
  }
}
// ... diğer kodlar ...
String get currentPlayerName => players.isNotEmpty ? players[currentPlayerIdx].name : "";
