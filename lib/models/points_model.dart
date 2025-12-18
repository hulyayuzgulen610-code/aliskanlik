class PointsModel {
  int points;
  int level;

  PointsModel({required this.points, required this.level});

  Map<String, dynamic> toJson() => {'points': points, 'level': level};

  factory PointsModel.fromJson(Map<String, dynamic> json) {
    return PointsModel(points: json['points'], level: json['level']);
  }
}
