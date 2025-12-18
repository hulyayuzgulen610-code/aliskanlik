import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/habit_model.dart';

class HabitService {
  static const String _habitKey = 'habits_v1';

  static Future<List<Habit>> loadHabits() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_habitKey);

    if (jsonString == null) {
      return [];
    }

    final List decoded = json.decode(jsonString);
    return decoded.map((e) => Habit.fromMap(e)).toList();
  }

  static Future<void> saveHabits(List<Habit> habits) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = json.encode(habits.map((h) => h.toMap()).toList());
    await prefs.setString(_habitKey, encoded);
  }
}
