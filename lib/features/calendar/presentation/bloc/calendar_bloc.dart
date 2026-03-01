import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/event_model.dart';
import '../../data/repositories/calendar_repository.dart';
import 'calendar_event.dart';
import 'calendar_state.dart';

class CalendarBloc extends Bloc<CalendarEvent, CalendarState> {
  final CalendarRepository _calendarRepository;

  CalendarBloc({required CalendarRepository calendarRepository})
    : _calendarRepository = calendarRepository,
      super(const CalendarState()) {
    on<LoadEvents>(_onLoadEvents);
    on<AddEvent>(_onAddEvent);
    on<DeleteEvent>(_onDeleteEvent);
  }

  Future<void> _onLoadEvents(
    LoadEvents event,
    Emitter<CalendarState> emit,
  ) async {
    emit(state.copyWith(status: CalendarStatus.loading));
    try {
      final events = await _calendarRepository.getEvents();
      emit(state.copyWith(status: CalendarStatus.success, events: events));
    } catch (e) {
      emit(
        state.copyWith(
          status: CalendarStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onAddEvent(AddEvent event, Emitter<CalendarState> emit) async {
    final newEvent = CalendarEventModel(
      id: const Uuid().v4(),
      title: event.title,
      dateTime: event.dateTime,
      description: event.description,
      colorValue: event.colorValue,
    );
    await _calendarRepository.addEvent(newEvent);
    add(LoadEvents());
  }

  Future<void> _onDeleteEvent(
    DeleteEvent event,
    Emitter<CalendarState> emit,
  ) async {
    await _calendarRepository.deleteEvent(event.id);
    add(LoadEvents());
  }
}
