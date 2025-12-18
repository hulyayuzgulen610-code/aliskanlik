import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:confetti/confetti.dart';

import '../../providers/auth_provider.dart';
import '../../providers/habit_provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/badge_provider.dart';

import '../calendar/calendar_page.dart';
import '../statistics/statistics_page.dart';
import '../badges/badges_page.dart';
import '../points/points_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ConfettiController _confettiController;
  bool _popupOpen = false;

  @override
  void initState() {
    super.initState();

    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _showBadgePopup(BadgeProvider badgeProvider) {
    if (_popupOpen || badgeProvider.lastUnlockedBadge == null) return;

    _popupOpen = true;
    _confettiController.play();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Yeni Rozet Kazandın! 🏅"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events, size: 60, color: Colors.amber),
            const SizedBox(height: 8),
            Text(
              badgeProvider.lastUnlockedBadge!.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(badgeProvider.lastUnlockedBadge!.description),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _popupOpen = false;
            },
            child: const Text("Harika! 🚀"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final habitProvider = context.watch<HabitProvider>();
    final badgeProvider = context.watch<BadgeProvider>();
    final auth = context.read<AuthProvider>();
    final theme = context.read<ThemeProvider>();

    final points = habitProvider.user.points;
    final level = habitProvider.user.level;

    if (badgeProvider.hasNewUnlockedBadge) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showBadgePopup(badgeProvider);
        badgeProvider.clearNewBadgeFlag();
      });
    }

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: const Text("Bugün ne yapıyoruz? 🚀"),
            actions: [
              IconButton(
                icon: const Icon(Icons.dark_mode),
                onPressed: theme.toggleTheme,
              ),
              IconButton(
                icon: const Icon(Icons.logout),
                onPressed: auth.logout,
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _xpCard(points, level),
                const SizedBox(height: 20),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    children: [
                      _homeCard(
                        title: "Takvim",
                        icon: Icons.calendar_month,
                        color: Colors.deepPurple,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CalendarPage(),
                          ),
                        ),
                      ),
                      _homeCard(
                        title: "İstatistik",
                        icon: Icons.bar_chart,
                        color: Colors.blue,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const StatsPage()),
                        ),
                      ),
                      _homeCard(
                        title: "Rozetler",
                        icon: Icons.emoji_events,
                        color: Colors.orange,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const BadgesPage()),
                        ),
                      ),
                      _homeCard(
                        title: "Puanlar",
                        icon: Icons.star,
                        color: Colors.green,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const PointsPage()),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        Align(
          alignment: Alignment.topCenter,
          child: ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
          ),
        ),
      ],
    );
  }

  Widget _xpCard(int points, int level) {
    final progress = (points % 100) / 100;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [Color(0xFF6A5AE0), Color(0xFFB983FF)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Seviye $level ✨",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 14,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: 8),
          Text("$points XP", style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _homeCard({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: color.withOpacity(0.15),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 42, color: color),
              const SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
