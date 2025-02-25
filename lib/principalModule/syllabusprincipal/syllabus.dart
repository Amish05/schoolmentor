// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/syllabusprincipal/syllabustabs.dart';
import 'package:school_mentor/tutorialButton.dart';

class syllabusPrincipal extends StatefulWidget {
  const syllabusPrincipal({super.key});

  @override
  State<syllabusPrincipal> createState() => _syllabusPrincipalState();
}

class _syllabusPrincipalState extends State<syllabusPrincipal> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'syllabusPrincipal',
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
              syllabusPrincipalTabs(),
            ],
          ),
        ),
      ),
    );
  }
}
