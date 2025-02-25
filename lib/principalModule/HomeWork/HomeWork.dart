// ignore_for_file: camel_case_types, prefer_typing_uninitialized_variables, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/HomeWork/HomeWorkDetialtab.dart';
import 'package:school_mentor/tutorialButton.dart';

class HomeWork extends StatefulWidget {
 
  HomeWork({super.key, });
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
            'Homework',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(20),
                child: TutorialButton(),
              ),
              HomeWorkTab(
              ),
            ],
          ),
        ),
      ),
    );
  }
}
