import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:uuid/uuid.dart';

import '../../models/habit_model.dart';
import '../../models/badge_model.dart';
import '../../providers/habit_provider.dart';
import '../../providers/stats_provider.dart';
import '../../providers/badge_provider.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _selectedDay = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
  );
  DateTime _focusedDay = DateTime.now();

  final TextEditingController _controller = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // 🔔 ROZET POPUP
    final badgeProvider = context.read<BadgeProvider>();
    if (badgeProvider.hasNewUnlockedBadge &&
        badgeProvider.lastUnlockedBadge != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showBadgePopup(badgeProvider.lastUnlockedBadge!);
        badgeProvider.clearNewBadgeFlag();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final habitProvider = context.watch<HabitProvider>();
    final statsProvider = context.read<StatsProvider>();
    final badgeProvider = context
        .read<BadgeProvider>(); // watch yerine read kullandık

    final habitsForDay = habitProvider.habits.where((h) {
      return h.date.year == _selectedDay.year &&
          h.date.month == _selectedDay.month &&
          h.date.day == _selectedDay.day;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Takvim 📆")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddHabitDialog(context),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2035, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = DateTime(
                  selectedDay.year,
                  selectedDay.month,
                  selectedDay.day,
                );
                _focusedDay = focusedDay;
              });
            },
            calendarStyle: const CalendarStyle(
              todayDecoration: BoxDecoration(
                color: Colors.deepPurple,
                shape: BoxShape.circle,
              ),
              selectedDecoration: BoxDecoration(
                color: Colors.deepPurpleAccent,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: habitsForDay.isEmpty
                ? const Center(
                    child: Text(
                      "Bu güne ait alışkanlık yok 🌱",
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    itemCount: habitsForDay.length,
                    itemBuilder: (context, index) {
                      final habit = habitsForDay[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          title: Text(habit.title),
                          leading: Checkbox(
                            value: habit.status == HabitStatus.completed,
                            onChanged: (_) async {
                              await habitProvider.toggleHabit(
                                habit,
                                statsProvider,
                                badgeProvider,
                              );
                            },
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () async {
                              await habitProvider.deleteHabit(
                                habit,
                                statsProvider,
                                badgeProvider,
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void _showAddHabitDialog(BuildContext context) {
    final habitProvider = context.read<HabitProvider>();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Yeni Alışkanlık"),
        content: TextField(
          controller: _controller,
          decoration: const InputDecoration(hintText: "Alışkanlık adı"),
        ),
        actions: [
          TextButton(
            onPressed: () {
              _controller.clear();
              Navigator.pop(context);
            },
            child: const Text("İptal"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (_controller.text.trim().isEmpty) return;

              final habit = Habit(
                id: const Uuid().v4(),
                title: _controller.text.trim(),
                date: _selectedDay,
                status: HabitStatus.active,
              );

              await habitProvider.addHabit(habit);
              _controller.clear();
              Navigator.pop(context);
            },
            child: const Text("Ekle"),
          ),
        ],
      ),
    );
  }

  void _showBadgePopup(BadgeModel badge) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("🎉 Rozet Kazandın!"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              badge.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(badge.description),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Harika! 🚀"),
          ),
        ],
      ),
    );
  }
}
