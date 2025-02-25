// ignore_for_file: camel_case_types, file_names

import 'package:flutter/material.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/studentmodule/fee/FeePagetabs.dart';

class FeePage extends StatefulWidget {
   final StudentUserdata studentData;
  const FeePage({
    Key? key,
    required this.studentData,

  }) : super(key: key);

  @override
  State<FeePage> createState() => _FeePageState();
}

class _FeePageState extends State<FeePage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Fee',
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
              FeePagetabs(
              studentData: widget.studentData,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
