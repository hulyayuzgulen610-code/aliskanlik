import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/badge_provider.dart';
import '../../widgets/badge_item.dart';

class BadgesPage extends StatelessWidget {
  const BadgesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final badgeProvider = context.watch<BadgeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Rozetler 🏅")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: badgeProvider.badges.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
          ),
          itemBuilder: (context, index) {
            return BadgeItem(badge: badgeProvider.badges[index]);
          },
        ),
      ),
    );
  }
}
