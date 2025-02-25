import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/syllabus/syllabusDetialcard.dart';
import 'package:school_mentor/tutorialButton.dart';

class syllabusDetailPage extends StatefulWidget {
  const syllabusDetailPage({super.key});

  @override
  State<syllabusDetailPage> createState() => _syllabusDetailPageState();
}

class _syllabusDetailPageState extends State<syllabusDetailPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Details',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const TutorialButton(),
              const SizedBox(
                height: 10,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: syllabusDetailCard(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
