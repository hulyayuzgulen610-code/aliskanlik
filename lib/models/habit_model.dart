enum HabitStatus { active, completed, deleted }

class Habit {
  final String id;
  final String title;
  final DateTime date;
  HabitStatus status;

  Habit({
    required this.id,
    required this.title,
    required this.date,
    this.status = HabitStatus.active,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'date': date.toIso8601String(),
      'status': status.name,
    };
  }

  factory Habit.fromMap(Map<String, dynamic> map) {
    return Habit(
      id: map['id'],
      title: map['title'],
      date: DateTime.parse(map['date']),
      status: HabitStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => HabitStatus.active,
      ),
    );
  }
}
