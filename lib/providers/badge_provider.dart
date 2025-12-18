import 'package:flutter/material.dart';
import '../models/badge_model.dart';

class BadgeProvider extends ChangeNotifier {
  final List<BadgeModel> _badges = [
    BadgeModel(
      id: "first",
      title: "İlk Adım 👣",
      description: "İlk alışkanlığını tamamladın",
      requiredCount: 1,
    ),
    BadgeModel(
      id: "three",
      title: "Kararlı 💪",
      description: "3 alışkanlık tamamladın",
      requiredCount: 3,
    ),
    BadgeModel(
      id: "five",
      title: "Disiplinli 🧠",
      description: "5 alışkanlık tamamladın",
      requiredCount: 5,
    ),
    BadgeModel(
      id: "ten",
      title: "Efsane 🔥",
      description: "10 alışkanlık tamamladın",
      requiredCount: 10,
    ),
  ];

  BadgeModel? _lastUnlockedBadge;
  bool _hasNewUnlockedBadge = false;

  List<BadgeModel> get badges => _badges;

  BadgeModel? get lastUnlockedBadge => _lastUnlockedBadge;
  bool get hasNewUnlockedBadge => _hasNewUnlockedBadge;

  void clearNewBadgeFlag() {
    _hasNewUnlockedBadge = false;
    _lastUnlockedBadge = null;
  }

  void checkBadges(int completedHabitCount) {
    for (int i = 0; i < _badges.length; i++) {
      final badge = _badges[i];

      if (!badge.unlocked && completedHabitCount >= badge.requiredCount) {
        _badges[i] = badge.copyWith(unlocked: true);

        _lastUnlockedBadge = _badges[i];
        _hasNewUnlockedBadge = true;

        notifyListeners();
        break;
      }
    }
  }
}
