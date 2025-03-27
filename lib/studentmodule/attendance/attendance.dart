// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/studentmodule/attendance/attendancerecord.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/ServerUser.dart';
import 'package:http/http.dart' as http;

class AttendancePage extends StatefulWidget {
  final StudentUserdata studentData;
  const AttendancePage({
    Key? key,
    required this.studentData,
  }) : super(key: key);

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  String StatusAttendance = '';
  String Markedbyname = 'Unknown';
  String profilepic = '';
  void AttendanceStatus() async {
    final response = await http.get(
      Uri.parse(
          '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/student/${ServerUser().idfrom_Member}/attendance/today/status/'),
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
      },
    );

    if (response.statusCode == 200) {
      setState(() {
        final data = json.decode(response.body);
        if (data != null && data.isNotEmpty) {
          StatusAttendance = data['status'];
          Markedbyname = data['created_by'];
          profilepic = data['profile'];
        } else {
          StatusAttendance = 'Unknown';
          Markedbyname = 'Unknown';
          profilepic = '';
        }
      });
    } else {}
  }

  @override
  void initState() {
    super.initState();
    AttendanceStatus();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Attendance',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(20),
                child: TutorialButton(),
              ),
              const Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text("Today's"),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Card(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  elevation: 1.0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0, top: 8),
                        child: Row(
                          children: [
                            Image.network(
                              profilepic,
                              width: 36.0,
                              height: 36.0,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Marked By',
                                  style: TextStyle(
                                    fontSize: 10.0,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: 4,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                                Text(
                                  Markedbyname,
                                  style: const TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w400,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 30,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(255, 93, 216, 208),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 10.0),
                                child: Text(
                                  widget.studentData.name,
                                  style: const TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: 'Poppins',
                                      color:
                                          Color.fromARGB(255, 255, 255, 255)),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 10.0),
                                child: Text(
                                  StatusAttendance,
                                  style: const TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: 'Poppins',
                                      color:
                                          Color.fromARGB(255, 255, 255, 255)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 1.0,
                    width: screenWidth * 0.38,
                    color: const Color.fromARGB(39, 0, 0, 0),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.0),
                    child: Text(
                      'History',
                      style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Poppins',
                          color: Color.fromARGB(39, 0, 0, 0)),
                    ),
                  ),
                  Container(
                    height: 1.0,
                    width: screenWidth * 0.38,
                    color: const Color.fromARGB(39, 0, 0, 0),
                  ),
                ],
              ),
              AttendanceRecord(
                studentData: widget.studentData,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
