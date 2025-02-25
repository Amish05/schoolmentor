// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:school_mentor/principalModule/NoticeBoard/Event.dart';

class EventList extends StatelessWidget {
  final List<Event> events;
  const EventList({
    Key? key,
    required this.events,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const colors = [
      Color.fromRGBO(93, 216, 208, 1),
      Color.fromRGBO(149, 134, 251, 1),
      Color.fromRGBO(236, 176, 205, 1),
    ];
    return Expanded(
      child: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          final int colorIndex = index % colors.length;
          final Color color = colors[colorIndex];
          DateTime dateTime = events[index].date;

          String formattedDate = DateFormat('MMM\nd').format(dateTime);
          return Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 8),
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: color,
            ),
            child: Row(
              children: [
                Container(
                  // height: 60,
                  width: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromRGBO(
                        1, 4, 13, 1), // Example background color
                  ),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    formattedDate,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                      color: Color.fromRGBO(255, 255, 255, 1),
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 8,
                    ),
                    Text(
                      events[index].title,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                    ),
                    Text(
                      events[index].description,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                    )
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
