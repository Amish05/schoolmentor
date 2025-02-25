// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/Result/ResultsDetialtab.dart';
import 'package:school_mentor/tutorialButton.dart';

class Results extends StatefulWidget {
  const Results({super.key});

  @override
  State<Results> createState() => _ResultsState();
}

class _ResultsState extends State<Results> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Results',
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
              ResultsTab(),
            ],
          ),
        ),
      ),
    );
  }
}
