import '../models/event_model.dart';

abstract class CalendarRepository {
  Future<List<CalendarEventModel>> getEvents();
  Future<void> addEvent(CalendarEventModel event);
  Future<void> deleteEvent(String id);
}
