import 'package:equatable/equatable.dart';

abstract class CalendarEvent extends Equatable {
  const CalendarEvent();

  @override
  List<Object> get props => [];
}

class LoadEvents extends CalendarEvent {}

class AddEvent extends CalendarEvent {
  final String title;
  final DateTime dateTime;
  final String? description;
  final int colorValue;

  const AddEvent({
    required this.title,
    required this.dateTime,
    this.description,
    required this.colorValue,
  });

  @override
  List<Object> get props => [title, dateTime, colorValue];
}

class DeleteEvent extends CalendarEvent {
  final String id;
  const DeleteEvent(this.id);

  @override
  List<Object> get props => [id];
}
