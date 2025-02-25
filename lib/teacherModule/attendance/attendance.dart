// ignore_for_file: camel_case_types, prefer_typing_uninitialized_variables, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/teacherModule/attendance/attendanceDetialtab.dart';
import 'package:school_mentor/tutorialButton.dart';

class attendance extends StatefulWidget {
 const attendance({super.key, });

  @override
  State<attendance> createState() => _attendanceState();
}

class _attendanceState extends State<attendance> {
  @override
  void initState() {
    super.initState();
  }

  Widget build(BuildContext context) {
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
        body: const SingleChildScrollView(
          child: Column(
            children: [
               Padding(
                padding: EdgeInsets.all(20),
                child: TutorialButton(),
              ),
              attendanceTab(
                
              ),
            ],
          ),
        ),
      ),
    );
  }
}
