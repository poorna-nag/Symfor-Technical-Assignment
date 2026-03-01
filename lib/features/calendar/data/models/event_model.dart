import 'package:equatable/equatable.dart';

class CalendarEventModel extends Equatable {
  final String id;
  final String title;
  final String? description;
  final DateTime dateTime;
  final int colorValue; // To store color info

  const CalendarEventModel({
    required this.id,
    required this.title,
    this.description,
    required this.dateTime,
    required this.colorValue,
  });

  @override
  List<Object?> get props => [id, title, description, dateTime, colorValue];

  CalendarEventModel copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? dateTime,
    int? colorValue,
  }) {
    return CalendarEventModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dateTime: dateTime ?? this.dateTime,
      colorValue: colorValue ?? this.colorValue,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dateTime': dateTime.toIso8601String(),
      'colorValue': colorValue,
    };
  }

  factory CalendarEventModel.fromJson(Map<String, dynamic> json) {
    return CalendarEventModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      dateTime: DateTime.parse(json['dateTime']),
      colorValue: json['colorValue'],
    );
  }
}
