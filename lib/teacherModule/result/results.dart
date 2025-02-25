// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/teacherModule/Result/ResultsDetialtab.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/teacherModule/result/resultsDetialpage.dart';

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
        body: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(20),
              child: TutorialButton(),
            ),
            const ResultsTab(),
            const SizedBox(
              height: 10,
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.only(left: 12, right: 12),
              child: RoundedButton(
                textColor: Colors.white,
                color: const Color.fromRGBO(78, 116, 249, 1),
                text: 'Fetch',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ResultsDetailPage(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
