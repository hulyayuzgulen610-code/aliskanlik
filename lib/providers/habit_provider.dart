import 'package:flutter/material.dart';
import '../models/habit_model.dart';
import '../models/user_model.dart';
import '../services/habit_service.dart';
import 'stats_provider.dart';
import 'badge_provider.dart';

class HabitProvider extends ChangeNotifier {
  List<Habit> _habits = [];
  final UserModel _user = UserModel(points: 0);

  List<Habit> get habits =>
      _habits.where((h) => h.status != HabitStatus.deleted).toList();

  UserModel get user => _user;

  int get completedCount =>
      _habits.where((h) => h.status == HabitStatus.completed).length;

  Future<void> loadHabits() async {
    _habits = await HabitService.loadHabits();
    notifyListeners();
  }

  Future<void> addHabit(Habit habit) async {
    _habits.add(habit);
    await HabitService.saveHabits(_habits);
    notifyListeners();
  }

  Future<void> toggleHabit(
    Habit habit,
    StatsProvider stats,
    BadgeProvider badges,
  ) async {
    if (habit.status == HabitStatus.completed) {
      habit.status = HabitStatus.active;
      _user.points -= 10;
      stats.removeHabit(habit);
    } else {
      habit.status = HabitStatus.completed;
      _user.points += 10;

      stats.addCompletedHabit(habit);

      badges.checkBadges(completedCount);
    }

    if (_user.points < 0) _user.points = 0;
    _user.updateLevel();

    await HabitService.saveHabits(_habits);
    notifyListeners();
  }

  Future<void> deleteHabit(
    Habit habit,
    StatsProvider stats,
    BadgeProvider badges,
  ) async {
    if (habit.status == HabitStatus.completed) {
      _user.points -= 10;
      if (_user.points < 0) _user.points = 0;
      _user.updateLevel();

      stats.removeHabit(habit);
    }

    habit.status = HabitStatus.deleted;

    badges.checkBadges(completedCount);

    await HabitService.saveHabits(_habits);
    notifyListeners();
  }
}
