import 'package:flutter/material.dart';
import '../data/elements.dart';
import '../models/element_card.dart';
import '../l10n/app_localizations.dart';

class DrawBagScreen extends StatefulWidget {
  const DrawBagScreen({Key? key}) : super(key: key);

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
        drawnBall = bag.removeAt(0);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(loc.translate('draw_bag_title'))),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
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
                      ? loc.translate('draw_bag_tap')
                      : loc.translate('draw_bag_empty'),
                  style: const TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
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
            child: Text(loc.translate('draw_bag_reset')),
          ),
        ],
      ),
    );
  }
}
