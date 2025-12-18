import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/habit_provider.dart';
import '../../providers/badge_provider.dart';
import '../../models/habit_model.dart';

class PointsPage extends StatelessWidget {
  const PointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final habitProvider = context.watch<HabitProvider>();
    final badgeProvider = context.watch<BadgeProvider>();

    final user = habitProvider.user;

    final completedHabits = habitProvider.habits
        .where((h) => h.status == HabitStatus.completed)
        .toList();

    final unlockedBadges = badgeProvider.badges
        .where((b) => b.unlocked)
        .toList();

    final lockedBadges = badgeProvider.badges
        .where((b) => !b.unlocked)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Puanlar 🏆"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Card(
              elevation: 6,
              color: Colors.deepPurple[100],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: ListTile(
                title: Text(
                  "Seviye ${user.level}",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text("${user.points} XP • Devam et 🔥"),
                trailing: const Icon(Icons.star, color: Colors.amber, size: 34),
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              "Tamamlanan Alışkanlıklar ✅",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            completedHabits.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(
                      "Henüz tamamlanan alışkanlık yok 🌱\nİlk adımı at!",
                      textAlign: TextAlign.center,
                    ),
                  )
                : Column(
                    children: completedHabits.map((habit) {
                      return Card(
                        child: ListTile(
                          title: Text(habit.title),
                          trailing: const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                          ),
                        ),
                      );
                    }).toList(),
                  ),

            const SizedBox(height: 32),

            const Text(
              "Rozetler 🏅",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            unlockedBadges.isNotEmpty
                ? GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                    itemCount: unlockedBadges.length,
                    itemBuilder: (context, index) {
                      final badge = unlockedBadges[index];
                      return _badgeCard(title: badge.title, unlocked: true);
                    },
                  )
                : const Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(
                      "Henüz rozet kazanmadın 😢\nAma çok yaklaştın!",
                      textAlign: TextAlign.center,
                    ),
                  ),

            const SizedBox(height: 20),

            if (lockedBadges.isNotEmpty) ...[
              const Text(
                "Yaklaşan Rozetler 🔒",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: lockedBadges.length,
                itemBuilder: (context, index) {
                  final badge = lockedBadges[index];
                  return _badgeCard(title: badge.title, unlocked: false);
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _badgeCard({required String title, required bool unlocked}) {
    return Card(
      color: unlocked ? Colors.deepPurple : Colors.grey[300],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: unlocked ? Colors.white : Colors.grey[600],
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
