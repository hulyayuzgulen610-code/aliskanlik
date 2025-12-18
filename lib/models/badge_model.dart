class BadgeModel {
  final String id;
  final String title;
  final String description;
  final int requiredCount;
  final bool unlocked;

  BadgeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.requiredCount,
    this.unlocked = false,
  });

  BadgeModel copyWith({bool? unlocked}) {
    return BadgeModel(
      id: id,
      title: title,
      description: description,
      requiredCount: requiredCount,
      unlocked: unlocked ?? this.unlocked,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'requiredCount': requiredCount,
      'unlocked': unlocked,
    };
  }

  factory BadgeModel.fromMap(Map<String, dynamic> map) {
    return BadgeModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      requiredCount: map['requiredCount'] ?? 0,
      unlocked: map['unlocked'] ?? false,
    );
  }
}
