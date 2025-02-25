import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:school_mentor/studentmodule/NoticeBoard/Event.dart';

class EventList extends StatelessWidget {
  final List<Event> events;

  // Color assignment map to keep track of each event's assigned color
  final Map<int, Color> eventColors = {};

  // Define the available colors to be used for events
  static const colors = [
    Color.fromRGBO(93, 216, 208, 1),
    Color.fromRGBO(149, 134, 251, 1),
    Color.fromRGBO(236, 176, 205, 1),
  ];

  EventList({
    Key? key,
    required this.events,
  }) : super(key: key) {
    // Assign colors to each event based on their index to maintain consistency
    for (int i = 0; i < events.length; i++) {
      eventColors[events[i].hashCode] = colors[i % colors.length];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];
          final eventColor = eventColors[event.hashCode] ?? colors[0];
          final DateTime startDate = event.date;

          // Format the date range display
          String formattedDate = DateFormat('MMM\nd').format(startDate);

          return Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: eventColor,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromRGBO(1, 4, 13, 1),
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize:
                        MainAxisSize.min, // Set to minimize the height
                    children: [
                      const SizedBox(height: 8),
                      Text(
                        event.title,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Color.fromRGBO(255, 255, 255, 1),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Flexible(
                        fit: FlexFit
                            .loose, // Allow the description to take only the space it needs
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: Text(
                            event.description,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Color.fromRGBO(255, 255, 255, 1),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
