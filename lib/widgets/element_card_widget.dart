import 'package:flutter/material.dart';
import '../models/element_card.dart';

class ElementCardWidget extends StatelessWidget {
  final ElementCard element;
  const ElementCardWidget({required this.element, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(element.symbol, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(element.name, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 4),
            Text('Atomic No: ${element.atomicNumber}', style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
