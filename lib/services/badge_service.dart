// services/badge_service.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/badge_model.dart';

class BadgeService {
  static const String _badgeKey = 'badges_v1';

  /// 🔰 Varsayılan rozetler
  static List<BadgeModel> defaultBadges = [
    BadgeModel(
      id: 'b1',
      title: 'Başlangıç 🚀',
      description: 'İlk alışkanlığı tamamla',
      requiredCount: 1,
    ),
    BadgeModel(
      id: 'b2',
      title: 'İstikrarlı 🔥',
      description: '5 alışkanlık tamamla',
      requiredCount: 5,
    ),
    BadgeModel(
      id: 'b3',
      title: 'Makine 🤖',
      description: '10 alışkanlık tamamla',
      requiredCount: 10,
    ),
    BadgeModel(
      id: 'b4',
      title: 'Usta 🏆',
      description: '50 XP topla',
      requiredCount: 50,
    ),
    BadgeModel(
      id: 'b5',
      title: 'Efsane 🌟',
      description: '100 XP topla',
      requiredCount: 100,
    ),
  ];

  static Future<List<BadgeModel>> loadBadges() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_badgeKey);

    if (jsonString == null) {
      await saveBadges(defaultBadges);
      return defaultBadges;
    }

    final List decoded = json.decode(jsonString);
    return decoded
        .map((e) => BadgeModel.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  static Future<void> saveBadges(List<BadgeModel> badges) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = json.encode(badges.map((b) => b.toMap()).toList());
    await prefs.setString(_badgeKey, encoded);
  }

  static Future<List<BadgeModel>> checkBadges(
    int points,
    List<BadgeModel> badges,
  ) async {
    bool changed = false;

    final updated = badges.map((badge) {
      if (!badge.unlocked && points >= badge.requiredCount) {
        changed = true;
        return badge.copyWith(unlocked: true);
      }
      return badge;
    }).toList();

    if (changed) {
      await saveBadges(updated);
    }

    return updated;
  }
}
