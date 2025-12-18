import 'package:flutter/material.dart';
import '../models/badge_model.dart';

class BadgeItem extends StatelessWidget {
  final BadgeModel badge;

  const BadgeItem({super.key, required this.badge});

  @override
  Widget build(BuildContext context) {
    final isUnlocked = badge.unlocked;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isUnlocked
            ? Colors.deepPurple.withOpacity(0.15)
            : Colors.grey.withOpacity(0.1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isUnlocked ? Icons.emoji_events : Icons.lock,
            size: 40,
            color: isUnlocked ? Colors.deepPurple : Colors.grey,
          ),
          const SizedBox(height: 8),
          Text(
            badge.title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isUnlocked ? Colors.black : Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            badge.description,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }
}
