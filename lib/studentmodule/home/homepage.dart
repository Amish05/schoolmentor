// ignore_for_file: prefer_typing_uninitialized_variables, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/studentmodule/esential/academic_operations.dart';
import 'package:school_mentor/studentmodule/esential/carousel_slider.dart';
import 'package:school_mentor/tutorialButton.dart'; // import 'package:school_mentor/welcom/welcom.dart';

class HomePage extends StatefulWidget {
  final StudentUserdata studentData;
  const HomePage({
    Key? key,
    required this.studentData,

  }) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const TutorialButton(),
          const SizedBox(
            height: 10,
          ),
          SliderWithIndicator(),
          const SizedBox(
            height: 10,
          ),
          academic_operations(
            studentData: widget.studentData,
           ),
        ],
      ),
    );
  }
}
