// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/principalModule/task/TaskHometabs.dart';

class TaskHome extends StatefulWidget {
  const TaskHome({super.key});

  @override
  State<TaskHome> createState() => _TaskHomeState();
}

class _TaskHomeState extends State<TaskHome> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Tasks',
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
              TaskHometabs(),
            ],
          ),
        ),
      ),
    );
  }
}
