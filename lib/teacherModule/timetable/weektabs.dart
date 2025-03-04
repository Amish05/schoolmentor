// ignore_for_file: library_private_types_in_public_api, prefer_typing_uninitialized_variables, non_constant_identifier_names

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/ServerUser.dart';

class ScheduleWidget extends StatefulWidget {
  final String? sectionId;

  const ScheduleWidget({Key? key, required this.sectionId}) : super(key: key);

  @override
  _ScheduleWidgetState createState() => _ScheduleWidgetState();
}

class _ScheduleWidgetState extends State<ScheduleWidget> {
  final List<String> weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday'
  ];
  int selectedIndex = 0;
  List<Map<String, dynamic>> timetableData = [];
  bool isLoading = false;

  String getAbbreviatedWeekday(String fullDayName) {
    switch (fullDayName) {
      case 'Monday':
        return 'Mon';
      case 'Tuesday':
        return 'Tue';
      case 'Wednesday':
        return 'Wed';
      case 'Thursday':
        return 'Thu';
      case 'Friday':
        return 'Fri';
      case 'Saturday':
        return 'Sat';
      default:
        return fullDayName;
    }
  }

  @override
  void initState() {
    super.initState();
    fetchTimetableData(weekdays[selectedIndex]);
  }

  Future<void> fetchTimetableData(String day) async {
    setState(() {
      isLoading = true;
    });

    try {
      final Uri apiUrl = Uri.parse(
          '${ServerUser().baseUrl}/api/launchsetup/${ServerUser().userId}/timetable/');
      final response = await http.get(
        apiUrl.replace(queryParameters: {
          'section': widget.sectionId,
          'day': day.toLowerCase()
        }),
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
        },
      );

      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        List<Map<String, dynamic>> dayData =
            List<Map<String, dynamic>>.from(responseData['results']);

        setState(() {
          timetableData = dayData;
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load timetable data');
      }
    } catch (error) {
      print('Error fetching timetable data: $error');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      width: screenWidth * 0.9,
      height: screenHeight * 0.72,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: weekdays.asMap().entries.map((entry) {
              int index = entry.key;
              String day = entry.value;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                    timetableData = [];
                  });
                  fetchTimetableData(day);
                },
                child: Column(
                  children: [
                    Text(
                      getAbbreviatedWeekday(day),
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: selectedIndex == index
                            ? Colors.blue
                            : const Color.fromARGB(255, 117, 129, 143),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      height: 2,
                      width: screenWidth * 0.15,
                      color: selectedIndex == index
                          ? Colors.blue
                          : const Color.fromARGB(255, 117, 129, 143),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                        color: Color.fromARGB(255, 93, 216, 208)),
                  )
                : IndexedStack(
                    index: selectedIndex,
                    children:
                        weekdays.map((day) => _buildDayContent(day)).toList(),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildDayContent(String day) {
    List<Map<String, dynamic>> filteredData = timetableData.where((item) {
      return item['day'].toString().toLowerCase() == day.toLowerCase();
    }).toList();
    if (filteredData.isEmpty) {
      return Center(child: Text('No timetable data available for $day'));
    }

    return SingleChildScrollView(
      child: Column(
        children: filteredData.map((timetableItem) {
          String StaffImage =
              timetableItem['staff']?['image'] ?? 'images/timtabelimage.png';
          String ClassName = timetableItem['class_name'];
          String syllabusName = timetableItem['syllabus']?['name'] ?? 'Unknown';
          String staffName = timetableItem['staff']?['first_name'] ?? 'Unknown';
          String startTime = timetableItem['start_time'];
          String endTime = timetableItem['end_time'];

          DateTime startTimeParsed = DateTime.parse('1970-01-01T$startTime');
          DateTime endTimeParsed = DateTime.parse('1970-01-01T$endTime');

          int durationMinutes =
              endTimeParsed.difference(startTimeParsed).inMinutes;

          if (timetableItem['break_time'] == true) {
            return _buildBreakCard(
              startTime: startTime,
              endTime: endTime,
              durationMinutes: durationMinutes,
            );
          } else {
            return _buildTimetableCard(
              StaffImage: StaffImage,
              ClassName: ClassName,
              syllabusName: syllabusName,
              staffName: staffName,
              startTime: startTime,
              endTime: endTime,
              durationMinutes: durationMinutes,
            );
          }
        }).toList(),
      ),
    );
  }

  Widget _buildBreakCard({
    required String startTime,
    required String endTime,
    required int durationMinutes,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 5, bottom: 5),
      child: Card(
        color: const Color.fromARGB(255, 93, 216, 208),
        elevation: 4.0,
        child: Row(
          children: [
            const SizedBox(
              width: 25,
            ),
            const Center(
              child: Text(
                'Brake',
                style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 16.0,
                    color: Colors.white),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    '$durationMinutes Minutes',
                    style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 14.0,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 40),
                  Text(
                    '$startTime - $endTime',
                    style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 14.0,
                        color: Colors.white),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimetableCard({
    required String ClassName,
    required String StaffImage,
    required String syllabusName,
    required String staffName,
    required String startTime,
    required String endTime,
    required int durationMinutes,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 5, bottom: 5),
      child: Card(
        color: Colors.white,
        elevation: 4.0,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:
                  const EdgeInsets.only(left: 8, right: 8, bottom: 8, top: 20),
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: NetworkImage(
                        '${ServerUser().baseUrl}:8000/media/$StaffImage'),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity, // Ensure it takes full width
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          staffName,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '$durationMinutes Minutes  ',
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                            color: Colors.black87,
                            height: 2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    ClassName,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          syllabusName,
                          style: const TextStyle(
                              fontFamily: 'Poppins', fontSize: 12.0),
                        ),
                        Text(
                          '$startTime - $endTime  ',
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                            color: Colors.black87,
                            height: 2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
