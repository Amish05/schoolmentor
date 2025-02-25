// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/StudentLeave/StudentleaveHometabs.dart';
import 'package:school_mentor/tutorialButton.dart';

class StudentleaveHome extends StatefulWidget {
  const StudentleaveHome({super.key});

  @override
  State<StudentleaveHome> createState() => _StudentleaveHomeState();
}

class _StudentleaveHomeState extends State<StudentleaveHome> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Student Leaves',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: const SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              TutorialButton(),
              SizedBox(
                height: 10,
              ),
              StudentleaveHometabs(),
            ],
          ),
        ),
      ),
    );
  }
}
