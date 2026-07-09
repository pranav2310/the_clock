class Reminder {
  final String id;
  final String title;
  final DateTime dateTime;
  final bool isCompleted;

  Reminder({
    required this.id,
    required this.title,
    required this.dateTime,
    this.isCompleted = false,
  });

  Map<String, dynamic> toMap(){
    return {
      'id':id,
      'title':title,
      'dateTime':dateTime.toIso8601String(),
      'isCompleted':isCompleted,
    };
  }

  factory Reminder.fromMap(Map<String, dynamic> map){
    return Reminder(
      id: map['id'],
      title: map['title'],
      dateTime: DateTime.parse(map['dateTime']),
      isCompleted: map['isCompleted'],
    );
  }

  Reminder copyWith({
    String? id,
    String? title,
    DateTime? dateTime,
    bool? isCompleted,
  }){
    return Reminder(
      id: id ?? this.id,
      title: title ?? this.title,
      dateTime: dateTime ?? this.dateTime,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}