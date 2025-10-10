import 'package:flutter/material.dart';
import '../data/elements.dart';
import '../models/element_card.dart';
import 'dart:math';

class DrawBagScreen extends StatefulWidget {
  @override
  State<DrawBagScreen> createState() => _DrawBagScreenState();
}

class _DrawBagScreenState extends State<DrawBagScreen> {
  late List<ElementCard> bag;
  ElementCard? drawnBall;

  @override
  void initState() {
    super.initState();
    resetBag();
  }

  void resetBag() {
    bag = List<ElementCard>.from(elements)..shuffle();
    drawnBall = null;
    setState(() {});
  }

  void drawBall() {
    if (bag.isNotEmpty) {
      setState(() {
        drawnBall = bag.removeAt(0); // Torbadan bir top çek
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Element Tombala Torbası")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Torba görseli gibi bir alan
          GestureDetector(
            onTap: () {
              if (bag.isNotEmpty) {
                drawBall();
              }
            },
            child: Column(
              children: [
                Icon(Icons.sports_basketball, size: 100, color: Colors.red),
                const SizedBox(height: 12),
                Text(
                  bag.isNotEmpty
                      ? "Torbadan bir top çekmek için dokun!"
                      : "Tüm toplar çekildi!",
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          // Çekilen topun gösterimi
          if (drawnBall != null)
            Card(
              color: Colors.yellow[100],
              shape: const CircleBorder(),
              elevation: 8,
              child: Container(
                width: 120,
                height: 120,
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      drawnBall!.symbol,
                      style: const TextStyle(
                          fontSize: 48, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      drawnBall!.atomicNumber.toString(),
                      style: const TextStyle(fontSize: 24),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: resetBag,
            child: const Text("Torbaya sıfırla"),
          ),
        ],
      ),
    );
  }
}
