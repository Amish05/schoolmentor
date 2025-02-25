import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/Result/ResultsDetialcard.dart';
import 'package:school_mentor/tutorialButton.dart';

class ResultsDetailPage extends StatefulWidget {
  const ResultsDetailPage({super.key});

  @override
  State<ResultsDetailPage> createState() => _ResultsDetailPageState();
}

class _ResultsDetailPageState extends State<ResultsDetailPage> {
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
                  child: ResultsDetailCard(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
