// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/teacherModule/syllabus/syllabustabs.dart';

class syllabus extends StatefulWidget {
  const syllabus({super.key});

  @override
  State<syllabus> createState() => _syllabusState();
}

class _syllabusState extends State<syllabus> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Syllabus',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const TutorialButton(),
              const SizedBox(
                height: 10,
              ),
              syllabusTabs(),
            ],
          ),
        ),
      ),
    );
  }
}
