import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'features/calendar/data/repositories/calendar_repository_impl.dart';
import 'features/calendar/presentation/bloc/calendar_bloc.dart';
import 'features/calendar/presentation/bloc/calendar_event.dart';
import 'features/calendar/presentation/screens/calendar_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SymforCalendarApp());
}

class SymforCalendarApp extends StatelessWidget {
  const SymforCalendarApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Repository instance
    final calendarRepository = CalendarRepositoryImpl();

    return MultiRepositoryProvider(
      providers: [RepositoryProvider.value(value: calendarRepository)],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                CalendarBloc(calendarRepository: calendarRepository)
                  ..add(LoadEvents()),
          ),
        ],
        child: MaterialApp(
          title: 'Symfor Calendar',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blueAccent,
              primary: Colors.blueAccent,
              surface: Colors.white,
            ),
            textTheme: GoogleFonts.interTextTheme(),
            appBarTheme: AppBarTheme(
              elevation: 0,
              centerTitle: false,
              backgroundColor: Colors.white,
              titleTextStyle: GoogleFonts.outfit(
                color: Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          home: const CalendarScreen(),
        ),
      ),
    );
  }
}
