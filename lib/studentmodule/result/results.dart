// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/studentmodule/result/resulttab.dart';

class ResultsPage extends StatefulWidget {
  const ResultsPage({super.key});

  @override
  State<ResultsPage> createState() => _ResultsPageState();
}

class _ResultsPageState extends State<ResultsPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Parents Result',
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TutorialButton(),
              const SizedBox(
                height: 10,
              ),
              ResultsTab(),
            ],
          ),
        ),
      ),
    );
  }
}
