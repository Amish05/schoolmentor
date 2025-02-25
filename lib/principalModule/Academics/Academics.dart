// ignore_for_file: camel_case_types, file_names

import 'package:flutter/material.dart';
// import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/principalModule/Academics/AcademicsPagetabs.dart';
import 'package:school_mentor/tutorialButton.dart';

class Academics extends StatefulWidget {

  const Academics({super.key, });

  @override
  State<Academics> createState() => _AcademicsState();
}

class _AcademicsState extends State<Academics> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Academics',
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
              AcademicsPagetabs(
                
              ),
            ],
          ),
        ),
      ),
    );
  }
}
