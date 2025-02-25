// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/datesheet/datesheetDetialtab.dart';
import 'package:school_mentor/tutorialButton.dart';

class dateSheet extends StatefulWidget {
  const dateSheet({super.key});

  @override
  State<dateSheet> createState() => _dateSheetState();
}

class _dateSheetState extends State<dateSheet> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Date Sheet',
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
              DateSheetTab(),
            ],
          ),
        ),
      ),
    );
  }
}
