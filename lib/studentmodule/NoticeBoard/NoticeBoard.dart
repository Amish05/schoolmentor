import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:school_mentor/studentmodule/NoticeBoard/Event.dart';
import 'package:school_mentor/studentmodule/NoticeBoard/EventList.dart';
import 'package:school_mentor/studentmodule/calender/calender.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:school_mentor/ServerUser.dart';

class NoticeBoard extends StatefulWidget {

  const NoticeBoard({
    Key? key,
    
  }) : super(key: key);

  @override
  State<NoticeBoard> createState() => _NoticeBoardState();
}

class _NoticeBoardState extends State<NoticeBoard> {
  List<Event> events = [];

  @override
  void initState() {
    super.initState();
    fetchEvents(); // Fetch events from the API when the widget is initialized
  }

  // Function to fetch events from the API
  Future<void> fetchEvents() async {
    try {
      final url =
          '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/activity-calendar/';

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);

        setState(() {
          events = data.map((event) {
            return Event(
              title: event['name'],
              description: event['purpose'],
              date: DateTime.parse(event['start_at']),
              enddate: DateTime.parse(event['end_at']),
            );
          }).toList();
        });
      } else {
        // Handle non-200 status codes
        print('Failed to load events: ${response.statusCode}');
      }
    } catch (error) {
      // Handle any errors during the fetch
      print('Error fetching events: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('MMMM, yyyy').format(now);

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Notice Board',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TutorialButton(),
              const SizedBox(height: 10),
              Expanded(
                flex: 2,
                child: YearlyCalendar(
                  onDateSelected: (day, month, year) {
                    // Action on date selected, kept as per your existing code
                  },
                  events: events, // Pass the fetched events to the calendar
                ),
              ),
              Text(
                formattedDate,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                  color: Color.fromRGBO(1, 4, 13, 1),
                ),
              ),
              const SizedBox(height: 10),
              EventList(
                events: events,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
