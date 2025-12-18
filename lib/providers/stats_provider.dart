import 'package:flutter/material.dart';
import '../models/habit_model.dart';

class StatsProvider extends ChangeNotifier {
  final List<Habit> _completedHabits = [];

  List<Habit> get completedHabits => _completedHabits;

  int get totalCompleted => _completedHabits.length;

  void addCompletedHabit(Habit habit) {
    if (!_completedHabits.any((h) => h.id == habit.id)) {
      _completedHabits.add(habit);
      notifyListeners();
    }
  }

  void removeHabit(Habit habit) {
    _completedHabits.removeWhere((h) => h.id == habit.id);
    notifyListeners();
  }

  Map<String, int> habitsByTitle() {
    final Map<String, int> data = {};
    for (final habit in _completedHabits) {
      data[habit.title] = (data[habit.title] ?? 0) + 1;
    }
    return data;
  }
}
