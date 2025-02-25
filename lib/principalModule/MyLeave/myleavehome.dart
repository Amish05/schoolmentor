// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/principalModule/MyLeave/MyLeaveHometabs.dart';

class MyLeaveHome extends StatefulWidget {
  const MyLeaveHome({super.key});

  @override
  State<MyLeaveHome> createState() => _MyLeaveHomeState();
}

class _MyLeaveHomeState extends State<MyLeaveHome> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'My Leaves',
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
              MyLeaveHometabs(),
            ],
          ),
        ),
      ),
    );
  }
}
