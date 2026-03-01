import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/event_model.dart';
import 'calendar_repository.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  final List<CalendarEventModel> _events = [
    CalendarEventModel(
      id: const Uuid().v4(),
      title: 'Technical Evaluation Round',
      description: 'Flutter Developer Technical Assignment with Symfor',
      dateTime: DateTime.now().add(const Duration(hours: 1)),
      colorValue: Colors.blue.value,
    ),
    CalendarEventModel(
      id: const Uuid().v4(),
      title:
          'Company Sync with All Hands Team Meeting for Next Quarter Goals 2026',
      description: 'Long title to test issue #2: Event Name Visibility',
      dateTime: DateTime.now().add(const Duration(days: 1)),
      colorValue: Colors.deepPurple.value,
    ),
    CalendarEventModel(
      id: const Uuid().v4(),
      title: 'Product Review (UI/UX Revision)',
      dateTime: DateTime.now(),
      colorValue: Colors.orange.value,
    ),
  ];

  @override
  Future<List<CalendarEventModel>> getEvents() async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 500));
    return _events;
  }

  @override
  Future<void> addEvent(CalendarEventModel event) async {
    _events.add(event);
  }

  @override
  Future<void> deleteEvent(String id) async {
    _events.removeWhere((e) => e.id == id);
  }
}
