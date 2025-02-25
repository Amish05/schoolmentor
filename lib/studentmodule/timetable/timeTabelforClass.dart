// ignore_for_file: camel_case_types, library_private_types_in_public_api, file_names, non_constant_identifier_names, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:school_mentor/studentmodule/timetable/weektabs.dart';

class timeTableforClass extends StatefulWidget {

  final SectionId;
  const timeTableforClass({
    Key? key,
    required this.SectionId,
    
  }) : super(key: key);

  @override
  _timeTableforClassState createState() => _timeTableforClassState();
}

class _timeTableforClassState extends State<timeTableforClass> {
  bool isLoadingSections = false;

  @override
  Widget build(BuildContext context) {
    // double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;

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
              padding: EdgeInsets.all(15.0),
              child: TutorialButton(),
            ),
            ScheduleWidget(
              sectionId: widget.SectionId,
            ),
          ],
        ),
      ),
    );
  }
}
