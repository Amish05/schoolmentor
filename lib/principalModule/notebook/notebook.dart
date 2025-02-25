// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/principalModule/notebook/notebookDetialtab.dart';

class notebook extends StatefulWidget {
  const notebook({super.key});

  @override
  State<notebook> createState() => _notebookState();
}

class _notebookState extends State<notebook> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Note Book',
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
              notebookTab(),
            ],
          ),
        ),
      ),
    );
  }
}
