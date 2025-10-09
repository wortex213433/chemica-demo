import 'package:flutter/material.dart';
import '../models/element_card.dart';

class ElementCardWidget extends StatelessWidget {
  final ElementCard element;
  const ElementCardWidget({required this.element, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Tombala kartı gibi: sadece sembol ve atom numarası, sade tasarım
    return Card(
      color: Colors.red[100],
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.red[400]!, width: 3),
      ),
      child: Container(
        width: 180,
        height: 180,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              element.symbol,
              style: const TextStyle(
                fontSize: 72, 
                fontWeight: FontWeight.bold, 
                color: Colors.red
              ),
            ),
            const SizedBox(height: 12),
            Text(
              element.atomicNumber.toString(),
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black87
              ),
            ),
          ],
        ),
      ),
    );
  }
}
