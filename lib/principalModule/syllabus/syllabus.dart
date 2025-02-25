// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/syllabus/syllabusDetialtab.dart';
import 'package:school_mentor/tutorialButton.dart';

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
        body: const SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(20),
                child: TutorialButton(),
              ),
              syllabusTab(),
            ],
          ),
        ),
      ),
    );
  }
}
