import 'package:fitnesstracker/core/utils/date.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:table_calendar/table_calendar.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ru_RU', null);

  runApp(
    MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.white),
      ),
      home: MainScreen(),
      debugShowCheckedModeBanner: false,
    ),
  );
}

class Event {
  final String title;
  final String type; // например: "meeting", "workout", "rest"

  Event(this.title, this.type);
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreen();
}

class _MainScreen extends State<MainScreen> {
  final DateTime _today = DateTime.now();
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();

  void _openBottomDrawer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      backgroundColor: Colors.white,
      builder: (context) {
        return SizedBox(
          child: Column(
            children: const [
              ListTile(leading: Icon(Icons.home), title: Text('Главная')),
              ListTile(leading: Icon(Icons.settings), title: Text('Настройки')),
              ListTile(leading: Icon(Icons.logout), title: Text('Выход')),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 16, left: 2, right: 2),
              child: _buildWeekCalendar(),
            ),
            Center(child: _buildEmtyMessage()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _buildStartButton(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeekCalendar() {
    final Map<DateTime, List<Event>> events = {
      DateTime.utc(2025, 8, 20): [
        Event('Встреча с клиентом', 'meeting'),
        Event('Зал', 'workout'),
      ],
      DateTime.utc(2025, 8, 21): [Event('Отдых', 'rest')],
    };

    final int dateComparison = compareDates(_today, _focusedDay);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                toBeginningOfSentenceCase(
                  DateFormat('MMMM yyyy', 'ru_RU').format(_focusedDay),
                ),
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Visibility(
                visible: dateComparison != 0,
                child: SizedBox(
                  height: 30,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      foregroundColor: Colors.black, // цвет текста
                      splashFactory: NoSplash.splashFactory,
                      overlayColor: Colors.transparent,
                    ),
                    onPressed: () {
                      setState(() {
                        _selectedDay = _today;
                        _focusedDay = _today;
                      });
                    },
                    child: Row(
                      children: [
                        Visibility(
                          visible: dateComparison == -1,
                          child: Row(
                            children: [
                              const Icon(Icons.arrow_back),
                              const SizedBox(width: 3),
                            ],
                          ),
                        ),
                        Text(
                          'Сегодня',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Visibility(
                          visible: dateComparison == 1,
                          child: Row(
                            children: [
                              const SizedBox(width: 3),
                              const Icon(Icons.arrow_forward),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        TableCalendar<Event>(
          locale: 'ru_RU',
          eventLoader: (day) {
            return events[DateTime.utc(day.year, day.month, day.day)] ?? [];
          },
          firstDay: DateTime.utc(2020, 1, 1),
          lastDay: DateTime.utc(2030, 12, 31),
          focusedDay: _focusedDay,
          calendarFormat: CalendarFormat.week, // показывает только неделю
          startingDayOfWeek: StartingDayOfWeek.monday,
          calendarStyle: const CalendarStyle(
            defaultTextStyle: TextStyle(fontWeight: FontWeight.w500),
            todayDecoration: BoxDecoration(
              color: Colors.grey,
              shape: BoxShape.circle,
            ),
            selectedDecoration: BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
            selectedTextStyle: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
            todayTextStyle: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          selectedDayPredicate: (day) {
            return isSameDay(_selectedDay, day);
          },
          onDaySelected: (selectedDay, focusedDay) {
            setState(() {
              _selectedDay = selectedDay;
              _focusedDay = focusedDay;
            });
          },
          onPageChanged: (focusedDay) {
            setState(() {
              _focusedDay = focusedDay;
            });
          },
          calendarBuilders: CalendarBuilders<Event>(
            markerBuilder: (context, day, events) {
              if (events.isEmpty) return const SizedBox();

              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: events.map((event) {
                  Color color;

                  switch (event.type) {
                    case 'meeting':
                      color = Colors.blue;
                      break;
                    case 'workout':
                      color = Colors.green;
                      break;
                    case 'rest':
                      color = Colors.red;
                      break;
                    default:
                      color = Colors.grey;
                  }

                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 1.5),
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  );
                }).toList(),
              );
            },
          ),
          headerVisible: false,
        ),
      ],
    );
  }

  Widget _buildEmtyMessage() {
    final int dateComparison = compareDates(_today, _selectedDay);

    String message = '💪 \n Сегодня ты ещё не тренировался';

    switch (dateComparison) {
      case -1:
        message = '📅 Тренировка ещё впереди';
        break;
      case 1:
        message = '⏳ Тренировка уже была';
        break;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          message,
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Text(
          "Чтобы начать — нажми «Выбрать тренировку»",
          style: TextStyle(color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildStartButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          _openBottomDrawer(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
        child: Text(
          'Выбрать тренировку',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
