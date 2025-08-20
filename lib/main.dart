import 'package:flutter/material.dart';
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

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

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
              child: TableCalendar(
                locale: 'ru_RU',
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: DateTime.now(),
                calendarFormat: CalendarFormat.week, // показывает только неделю
                startingDayOfWeek: StartingDayOfWeek.monday,
                calendarStyle: CalendarStyle(
                  defaultTextStyle: TextStyle(fontWeight: FontWeight.w500),
                  selectedDecoration: BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  selectedTextStyle: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                selectedDayPredicate: (day) {
                  return isSameDay(DateTime.now(), day);
                },
                headerVisible: false,
              ),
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

  Widget _buildEmtyMessage() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('🏃‍♂️', style: TextStyle(fontSize: 32)),
        const SizedBox(height: 12),
        Text(
          'Время размяться!',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.grey[900],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Сегодня ещё не было активности',
          style: TextStyle(fontSize: 14, color: Colors.grey[500]),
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
