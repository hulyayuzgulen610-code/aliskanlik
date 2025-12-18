class UserModel {
  int points;
  int level;

  UserModel({required this.points, this.level = 1});

  void updateLevel() {
    level = (points ~/ 100) + 1;
  }

  Map<String, dynamic> toMap() {
    return {'points': points, 'level': level};
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(points: map['points'] ?? 0, level: map['level'] ?? 1);
  }
}
