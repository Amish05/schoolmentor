// ignore_for_file: camel_case_types, prefer_typing_uninitialized_variables
import 'package:flutter/material.dart';
import 'package:school_mentor/studentmodule/HomeWork/HomeWorkDetialtab.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/tutorialButton.dart';

class HomeWork extends StatefulWidget {
  final StudentUserdata studentData;
  const HomeWork({
    Key? key,
    required this.studentData,
  }) : super(key: key);

  @override
  State<HomeWork> createState() => _HomeWorkState();
}

class _HomeWorkState extends State<HomeWork> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Home Work',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(20),
              child: TutorialButton(),
            ),
            HomeWorkTab(
              studentData: widget.studentData,
            ),
          ],
        ),
      ),
    );
  }
}
