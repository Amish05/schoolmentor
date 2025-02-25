// import 'package:flutter/material.dart';
// import 'package:school_mentor/principalModule/NoticeBoard/Event.dart';

// class YearlyCalendar extends StatefulWidget {
//   final List<Event> events; // List of events

//   const YearlyCalendar({Key? key, required this.events}) : super(key: key);

//   @override
//   _YearlyCalendarState createState() => _YearlyCalendarState();
// }

// class _YearlyCalendarState extends State<YearlyCalendar> {
//   late PageController _pageController;
//   late int _currentMonth;
//   late int _startingWeekday; // Starting weekday of January 1st

//   @override
//   void initState() {
//     super.initState();
//     final now = DateTime.now();
//     _currentMonth = now.month;
//     _startingWeekday = DateTime(now.year, 1, 1).weekday;
//     _pageController = PageController(initialPage: _currentMonth - 1);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return PageView.builder(
//       controller: _pageController,
//       onPageChanged: (int month) {
//         setState(() {
//           _currentMonth = month + 1;
//         });
//       },
//       itemCount: 12,
//       itemBuilder: (context, index) => _buildMonthView(index + 1),
//     );
//   }

//   Widget _buildMonthView(int month) {
//     final monthNames = [
//       'January',
//       'February',
//       'March',
//       'April',
//       'May',
//       'June',
//       'July',
//       'August',
//       'September',
//       'October',
//       'November',
//       'December'
//     ];

//     final List<String> dayNames = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

//     final List<String> monthNamesAdjacent = [];

//     // Calculate previous month
//     final prevMonthIndex = month == 1 ? 11 : month - 2;
//     monthNamesAdjacent.add(monthNames[prevMonthIndex]);

//     // Current month
//     monthNamesAdjacent.add(monthNames[month - 1]);

//     // Calculate next month
//     final nextMonthIndex = month == 12 ? 0 : month;
//     monthNamesAdjacent.add(monthNames[nextMonthIndex]);

//     final today = DateTime.now();
//     final firstDayOfMonth = DateTime(today.year, month, 1);
//     final startingWeekday =
//         firstDayOfMonth.weekday; // 1 for Monday, 7 for Sunday
//     final daysInMonth = DateTime(today.year, month + 1, 0).day;
//     final List<Widget> dateButtons = [];

//     // Add leading grayed-out dates from the previous month

//     if (startingWeekday != 0 || prevMonthIndex == 11) {
//       final prevMonth = month == 1 ? 12 : month - 1;
//       final prevMonthDays = DateTime(today.year, prevMonth + 1, 0).day;
//       final leadingDays = prevMonth == 12 ? _startingWeekday : startingWeekday;
//       if (startingWeekday != 7) {
//         for (int i = 0; i < leadingDays; i++) {
//           dateButtons.add(
//             Container(
//               height: 32,
//               width: 32,
//               alignment: Alignment.center,
//               child: Text(
//                 '${prevMonthDays - leadingDays + i + 1}',
//                 style: const TextStyle(color: Color.fromRGBO(117, 129, 143, 1)),
//               ),
//             ),
//           );
//         }
//       }
//     }

//     // Add current month's dates
//     for (int i = 1; i <= daysInMonth; i++) {
//       final date = DateTime(today.year, month, i);
//       final isToday = date.day == today.day && date.month == today.month;
//       final hasEvent = widget.events.any((event) => event.date == date);
//       final color = hasEvent // Highlight date with event
//           ? const Color.fromRGBO(244, 245, 246, 1) //  for event
//           : isToday
//               ? const Color.fromRGBO(236, 176, 205, 1) // Light pink for today
//               : Colors.transparent;
//       final textColor = isToday
//           ? Colors.white
//           : hasEvent
//               ? const Color.fromRGBO(117, 129, 143, 1)
//               : const Color.fromRGBO(
//                   1, 4, 13, 1); // Adjust text color based on event or today

//       dateButtons.add(
//         Container(
//           height: 32,
//           width: 32,
//           alignment: Alignment.center,
//           decoration: BoxDecoration(
//             color: color,
//             borderRadius: BorderRadius.circular(10.0),
//           ),
//           child: Text(
//             '$i',
//             style: TextStyle(
//               color: textColor,
//             ),
//           ),
//         ),
//       );
//     }

//     // Add trailing grayed-out dates from the next month
//     final trailingDays = (7 - (dateButtons.length % 7)) % 7;
//     for (int i = 1; i <= trailingDays; i++) {
//       dateButtons.add(
//         Container(
//           height: 32,
//           width: 32,
//           alignment: Alignment.center,
//           child: Text(
//             '$i',
//             style: const TextStyle(color: Color.fromRGBO(117, 129, 143, 1)),
//           ),
//         ),
//       );
//     }

//     // Rearrange the date buttons based on the starting weekday of January 1st
//     final leadingEmptyDays = (_startingWeekday - 1) % 7;
//     dateButtons.insertAll(
//       0,
//       List.generate(
//           leadingEmptyDays,
//           (_) => const SizedBox(
//                 width: 32,
//                 height: 32,
//               )),
//     );

// ignore_for_file: library_private_types_in_public_api

//     return Column(
//       // mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: monthNamesAdjacent.map((name) {
//               final textColor = name == monthNames[month - 1]
//                   ? const Color.fromRGBO(4, 13, 1, 1)
//                   : const Color.fromRGBO(117, 129, 143,
//                       1); // Color for current and adjacent months
//               return Text(
//                 name,
//                 style: TextStyle(
//                   fontFamily: 'Poppins',
//                   fontWeight: FontWeight.w700,
//                   fontSize: 22,
//                   color: textColor,
//                 ),
//               );
//             }).toList(),
//           ),
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: dayNames
//               .map((day) => Text(
//                     day,
//                     style: const TextStyle(
//                       fontFamily: 'Poppins',
//                       fontWeight: FontWeight.w500,
//                       fontSize: 16,
//                       color: Color.fromRGBO(117, 129, 143, 1),
//                     ),
//                   ))
//               .toList(),
//         ),
//         Expanded(
//           child: GridView.count(
//             padding: const EdgeInsets.only(bottom: 0),
//             shrinkWrap: true,
//             crossAxisCount: 7,
//             children: dateButtons,
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/calender/Event.dart';

class YearlyCalendar extends StatefulWidget {
  final List<Event> events; // List of events
  final Function(int day, int month, int year) onDateSelected;
  const YearlyCalendar({
    Key? key,
    required this.events,
    required this.onDateSelected,
  }) : super(key: key);

  @override
  _YearlyCalendarState createState() => _YearlyCalendarState();
}

class _YearlyCalendarState extends State<YearlyCalendar> {
  late PageController _pageController;
  late int _currentMonth;
  late int _startingWeekday; // Starting weekday of January 1st

  late int _selectedDay;
  late int _selectedMonth;
  late int _selectedYear;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _currentMonth = now.month;
    _startingWeekday = DateTime(now.year, 1, 1).weekday;
    _pageController = PageController(initialPage: _currentMonth - 1);
    _selectedDay = now.day;
    _selectedMonth = now.month;
    _selectedYear = now.year;
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _pageController,
      onPageChanged: (int month) {
        setState(() {
          _currentMonth = month + 1;
        });
      },
      itemCount: 12,
      itemBuilder: (context, index) => _buildMonthView(index + 1),
    );
  }

  Widget _buildMonthView(int month) {
    final monthNames = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];

    final List<String> dayNames = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

    final List<String> monthNamesAdjacent = [];

    // Calculate previous month
    final prevMonthIndex = month == 1 ? 11 : month - 2;
    monthNamesAdjacent.add(monthNames[prevMonthIndex]);

    // Current month
    monthNamesAdjacent.add(monthNames[month - 1]);

    // Calculate next month
    final nextMonthIndex = month == 12 ? 0 : month;
    monthNamesAdjacent.add(monthNames[nextMonthIndex]);

    final today = DateTime.now();
    final firstDayOfMonth = DateTime(today.year, month, 1);
    final startingWeekday =
        firstDayOfMonth.weekday; // 1 for Monday, 7 for Sunday
    final daysInMonth = DateTime(today.year, month + 1, 0).day;
    final List<Widget> dateButtons = [];

    // Add leading grayed-out dates from the previous month

    if (startingWeekday != 0 || prevMonthIndex == 11) {
      final prevMonth = month == 1 ? 12 : month - 1;
      final prevMonthDays = DateTime(today.year, prevMonth + 1, 0).day;
      final leadingDays = prevMonth == 12 ? _startingWeekday : startingWeekday;
      if (startingWeekday != 7) {
        for (int i = 0; i < leadingDays; i++) {
          dateButtons.add(
            Container(
              height: 32,
              width: 32,
              alignment: Alignment.center,
              child: Text(
                '${prevMonthDays - leadingDays + i + 1}',
                style: const TextStyle(color: Color.fromRGBO(117, 129, 143, 1)),
              ),
            ),
          );
        }
      }
    }

    // Add current month's dates
    for (int i = 1; i <= daysInMonth; i++) {
      final date = DateTime(today.year, month, i);
      final isToday = date.day == today.day && date.month == today.month;
      final hasEvent = widget.events.any((event) => event.date == date);
      final color = hasEvent // Highlight date with event
          ? const Color.fromRGBO(244, 245, 246, 1) //  for event
          : isToday
              ? const Color.fromRGBO(236, 176, 205, 1) // Light pink for today
              : Colors.transparent;
      final textColor = isToday
          ? Colors.white
          : hasEvent
              ? const Color.fromRGBO(117, 129, 143, 1)
              : const Color.fromRGBO(
                  1, 4, 13, 1); // Adjust text color based on event or today

      dateButtons.add(
        GestureDetector(
          onTap: () {
            setState(() {
              _selectedDay = i;
              _selectedMonth = month;
              _selectedYear = today.year;
            });
            widget.onDateSelected(_selectedDay, _selectedMonth, _selectedYear);
          },
          child: Container(
            height: 32,
            width: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Text(
              '$i',
              style: TextStyle(
                color: textColor,
              ),
            ),
          ),
        ),
      );
    }

    // Add trailing grayed-out dates from the next month
    final trailingDays = (7 - (dateButtons.length % 7)) % 7;
    for (int i = 1; i <= trailingDays; i++) {
      dateButtons.add(
        Container(
          height: 32,
          width: 32,
          alignment: Alignment.center,
          child: Text(
            '$i',
            style: const TextStyle(color: Color.fromRGBO(117, 129, 143, 1)),
          ),
        ),
      );
    }

    // Rearrange the date buttons based on the starting weekday of January 1st
    final leadingEmptyDays = (_startingWeekday - 1) % 7;
    dateButtons.insertAll(
      0,
      List.generate(
          leadingEmptyDays,
          (_) => const SizedBox(
                width: 32,
                height: 32,
              )),
    );

    return Column(
      // mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: monthNamesAdjacent.map((name) {
              final textColor = name == monthNames[month - 1]
                  ? const Color.fromRGBO(4, 13, 1, 1)
                  : const Color.fromRGBO(117, 129, 143,
                      1); // Color for current and adjacent months
              return Text(
                name,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700,
                  fontSize: 22,
                  color: textColor,
                ),
              );
            }).toList(),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: dayNames
              .map((day) => Text(
                    day,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Color.fromRGBO(117, 129, 143, 1),
                    ),
                  ))
              .toList(),
        ),
        Expanded(
          child: GridView.count(
            padding: const EdgeInsets.only(bottom: 0),
            shrinkWrap: true,
            crossAxisCount: 7,
            children: dateButtons,
          ),
        ),
      ],
    );
  }
}
