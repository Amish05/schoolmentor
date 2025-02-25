// ignore_for_file: prefer_typing_uninitialized_variables, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/principalModule/esential/academic_operations.dart';
import 'package:school_mentor/principalModule/esential/carousel_slider.dart';
import 'package:school_mentor/tutorialButton.dart';

class HomePage extends StatefulWidget {
  
  const HomePage({
    Key? key,
  }) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const TutorialButton(),
          const SizedBox(
            height: 10,
          ),
          SliderWithIndicator(),
          const SizedBox(
            height: 10,
          ),
         const academic_operations(
              ),
        ],
      ),
    );
  }
}
