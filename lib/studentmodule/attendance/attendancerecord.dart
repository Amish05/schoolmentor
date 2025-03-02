// ignore_for_file: library_private_types_in_public_api, avoid_print

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'dart:convert';
import 'package:school_mentor/ServerUser.dart';
import 'package:http/http.dart' as http;

class AttendanceRecord extends StatefulWidget {
  final StudentUserdata studentData;
  const AttendanceRecord({
    Key? key,
    required this.studentData,
  }) : super(key: key);

  @override
  _AttendanceRecordState createState() => _AttendanceRecordState();
}

class _AttendanceRecordState extends State<AttendanceRecord> {
  late String selectedMonth;
  late int selectedYear;
  late String monthLabel;
  late String yearLabel;
  late List<String> months;
  late Future<Map<String, dynamic>> attendanceFuture;
  Future<Map<String, dynamic>> fetchAttendanceRecord() async {
    final selectedMonthIndex = months.indexOf(selectedMonth) + 1;
    try {
      final response = await http.get(
        Uri.parse(
            '${ServerUser().baseUrl}/api/academic/${widget.studentData.User_id}/student/1/attendance/detail/?month=$selectedMonthIndex&year=$selectedYear'),
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
        },
      );
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data.isNotEmpty) {
          return {
            "Unmark": data["Unmark"] ?? '--',
            "Present": data["Present"] ?? '--',
            "Absent": data["Absent"] ?? '--',
            "Leave": data["Leave"] ?? '--',
          };
        }
      }
    } catch (e) {
      print("Exception: $e");
    }
    return {"Unmark": '--', "Present": '--', "Absent": '--', "Leave": '--'};
  }

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    selectedMonth = DateFormat('MMMM').format(now);
    selectedYear = now.year;
    monthLabel = 'Month';
    yearLabel = 'Year';
    months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    attendanceFuture = fetchAttendanceRecord();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color.fromARGB(255, 255, 255, 255),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color.fromARGB(255, 17, 50, 105),
                        Color.fromARGB(255, 100, 51, 221),
                        Color.fromARGB(255, 91, 26, 153),
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildDropdownField(
                        labelTitel: 'Month',
                        labelText: monthLabel,
                        value: selectedMonth,
                        items: months
                            .asMap()
                            .entries
                            .where((entry) {
                              final now = DateTime.now();
                              final currentYear = now.year;
                              final currentMonth = now.month;
                              return (selectedYear < currentYear ||
                                  entry.key + 1 <= currentMonth);
                            })
                            .map((entry) => DropdownMenuItem<String>(
                                  value: entry.value,
                                  child: Text(
                                    entry.value,
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ))
                            .toList(),
                        onChanged: (value) => setState(() {
                          selectedMonth = value!;
                          monthLabel = value;
                        }),
                      ),
                      _buildDropdownField(
                        labelTitel: 'Year',
                        labelText: yearLabel,
                        value: selectedYear.toString(),
                        items: List.generate(
                                6, (index) => DateTime.now().year - index)
                            .map((year) => DropdownMenuItem<String>(
                                  value: year.toString(),
                                  child: Text(
                                    year.toString(),
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ))
                            .toList(),
                        onChanged: (value) => setState(() {
                          selectedYear = int.parse(value!);
                          yearLabel = value;
                          updateMonthsList(selectedYear);
                        }),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20.0),
                RoundedButton(
                    textColor: Colors.white,
                    color: const Color.fromARGB(255, 78, 116, 249),
                    text: 'Show Attendance ',
                    onPressed: () {
                      setState(() {
                        attendanceFuture = fetchAttendanceRecord();
                      });
                    }),
              ],
            ),
          ),
        ),
        FutureBuilder<Map<String, dynamic>>(
          future: attendanceFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError || !snapshot.hasData) {
              return const Text("Error fetching attendance");
            } else {
              Map<String, dynamic> attendanceData = snapshot.data!;
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildAttendanceBox(
                      screenWidth,
                      screenHeight,
                      'Present',
                      const Color.fromRGBO(93, 216, 208, 1),
                      attendanceData["Present"].toString()),
                  _buildAttendanceBox(
                      screenWidth,
                      screenHeight,
                      'Absent',
                      const Color.fromRGBO(255, 115, 115, 1),
                      attendanceData["Absent"].toString()),
                  _buildAttendanceBox(
                      screenWidth,
                      screenHeight,
                      'Leave',
                      const Color.fromRGBO(8, 116, 249, 1),
                      attendanceData["Leave"].toString()),
                ],
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildAttendanceBox(
      double width, double height, String label, Color color, String value) {
    return Container(
      width: width * 0.25,
      height: height * 0.09,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: color.withOpacity(0.06),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(label, style: TextStyle(color: color)),
          Text(value, style: TextStyle(color: color)),
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String labelTitel,
    required String labelText,
    required String value,
    required List<DropdownMenuItem<String>> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      height: 52,
      width: MediaQuery.of(context).size.width * 0.9,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color.fromARGB(150, 255, 255, 255),
      ),
      child: Center(
        child: Padding(
          padding:
              const EdgeInsets.only(top: 8, left: 10, right: 10, bottom: 8),
          child: DropdownButtonFormField<String>(
            value: value,
            isExpanded: true,
            dropdownColor: const Color.fromARGB(150, 255, 255, 255),
            decoration: const InputDecoration.collapsed(hintText: ''),
            icon: const Icon(Icons.keyboard_arrow_down_rounded,
                color: Colors.white),
            hint: Text(
              // Set hint to show when nothing is chosen
              labelText,
              style: const TextStyle(
                  fontSize: 18, color: Color.fromARGB(255, 77, 74, 74)),
            ),
            items: items,
            onChanged: items.isNotEmpty ? onChanged : null,
          ),
        ),
      ),
    );
  }

  void updateMonthsList(int year) {
    final now = DateTime.now();
    final currentYear = now.year;
    final currentMonth = now.month;
    setState(() {
      if (year == currentYear) {
        months = List<String>.generate(currentMonth, (index) {
          return DateFormat('MMMM').format(DateTime(currentYear, index + 1));
        });
      } else {
        months = List<String>.generate(12, (index) {
          return DateFormat('MMMM').format(DateTime(year, index + 1));
        });
      }
    });
  }
}
