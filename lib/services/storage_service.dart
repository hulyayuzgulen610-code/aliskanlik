import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/habit_model.dart';
import '../models/user_model.dart';
import '../models/badge_model.dart';

class StorageService {
  static const String _habitKey = 'habits_v1';
  static const String _userKey = 'user_v1';
  static const String _badgeKey = 'badges_v1';

  static Future<void> saveHabits(List<Habit> habits) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = json.encode(habits.map((h) => h.toMap()).toList());
    await prefs.setString(_habitKey, encoded);
  }

  static Future<List<Habit>> loadHabits() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_habitKey);
    if (jsonString == null) return [];
    final List decoded = json.decode(jsonString);
    return decoded.map((e) => Habit.fromMap(e)).toList();
  }

  static Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = json.encode(user.toMap());
    await prefs.setString(_userKey, encoded);
  }

  static Future<UserModel?> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_userKey);
    if (jsonString == null) return null;
    final Map<String, dynamic> decoded = json.decode(jsonString);
    return UserModel.fromMap(decoded);
  }

  static Future<void> saveBadges(List<BadgeModel> badges) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = json.encode(badges.map((b) => b.toMap()).toList());
    await prefs.setString(_badgeKey, encoded);
  }

  static Future<List<BadgeModel>> loadBadges() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_badgeKey);
    if (jsonString == null) return [];
    final List decoded = json.decode(jsonString);
    return decoded.map((e) => BadgeModel.fromMap(e)).toList();
  }
}
