
import 'package:flutter/material.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  static const Color backgroundColor = Color(0xFF061B0D);
  static const Color cardColor = Color(0xFF14311E);
  static const Color goldColor = Color(0xFFE5B84B);
  static const Color textColor = Color(0xFFF3F6F4);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: const Text(
          'Disease Library',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: textColor),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Explore Wheat Diseases',
            style: TextStyle(
              color: textColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Learn about wheat diseases, their symptoms and prevention.',
            style: TextStyle(color: Color(0xFFB5C5B8)),
          ),
          const SizedBox(height: 20),
          _diseaseCard('Leaf Rust', 'Fungal disease affecting wheat leaves.'),
          _diseaseCard('Stripe Rust', 'Yellow stripes appear on wheat leaves.'),
          _diseaseCard('Stem Rust', 'Reddish-brown pustules develop on stems.'),
          _diseaseCard('Powdery Mildew', 'White powder-like patches appear on leaves.'),
          _diseaseCard('Healthy Wheat', 'Learn how to maintain healthy wheat crops.'),
        ],
      ),
    );
  }

  Widget _diseaseCard(String title, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF284F36)),
      ),
      child: Row(
        children: [
          const Icon(Icons.eco, color: goldColor, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFFB5C5B8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

