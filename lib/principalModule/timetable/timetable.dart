// ignore_for_file: prefer_typing_uninitialized_variables, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/principalModule/timetable/weektabs.dart';

class TimeTable extends StatefulWidget {
  final String? sectionId;


  const TimeTable(
      {Key? key,
      required this.sectionId})
      : super(key: key);
  @override
  State<TimeTable> createState() => _TimeTableState();
}

class _TimeTableState extends State<TimeTable> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Time Table',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(20),
              child: TutorialButton(),
            ),
            Expanded(
              child: ScheduleWidget(
                sectionId: widget.sectionId,
                
              ),
            ),
          ],
        ),
      ),
    );
  }
}
