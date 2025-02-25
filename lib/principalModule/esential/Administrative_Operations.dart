// ignore_for_file: camel_case_types, avoid_print, file_names

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/esential/Administrative_Operations_button.dart';
import 'package:school_mentor/principalModule/esential/Administrative_Operations_card.dart';

class Administrative_Operations extends StatefulWidget {
  const Administrative_Operations({super.key});

  @override
  State<Administrative_Operations> createState() =>
      _Administrative_OperationsState();
}

class _Administrative_OperationsState extends State<Administrative_Operations> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Text(
            "Administrative Operations",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Administrative_Operations_button(
              text_color: const Color.fromARGB(255, 35, 186, 216),
              color: const Color.fromARGB(51, 35, 186, 216),
              shadow: const Color.fromARGB(255, 05, 247, 255),
              imageaddrerss: 'images/Meetings.png',
              text: 'Meetings',
              onTap: () {
                print("Meetings");
              },
            ),
            Administrative_Operations_button(
              text_color: const Color.fromARGB(255, 143, 47, 255),
              color: const Color.fromARGB(51, 143, 47, 255),
              shadow: const Color.fromARGB(255, 237, 221, 255),
              imageaddrerss: 'images/Tasks.png',
              text: 'Tasks',
              onTap: () {
                print("Tasks");
              },
            ),
            Administrative_Operations_button(
              text_color: const Color.fromARGB(255, 255, 107, 6),
              color: const Color.fromARGB(51, 255, 107, 6),
              shadow: const Color.fromARGB(255, 255, 228, 210),
              imageaddrerss: 'images/Reports.png',
              text: 'Reports',
              onTap: () {
                print("Reports");
              },
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Administrative_Operations_card(
              color: const Color.fromARGB(255, 255, 255, 255),
              imageaddrerss: 'images/Suggestions.png',
              text: 'Suggestions',
              onTap: () {
                print("Suggestions");
              },
            ),
            Administrative_Operations_card(
              color: const Color.fromARGB(255, 255, 255, 255),
              imageaddrerss: 'images/Time_Table.png',
              text: 'Time Table',
              onTap: () {
                print("Time_Table");
              },
            ),
            Administrative_Operations_card(
              color: const Color.fromARGB(255, 255, 255, 255),
              imageaddrerss: 'images/School_Policies.png',
              text: 'School Policies',
              onTap: () {
                print("School_Policies");
              },
            ),
          ],
        )
      ],
    );
  }
}
