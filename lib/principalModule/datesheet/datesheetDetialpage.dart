import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/datesheet/datesheetDetialcard.dart';
import 'package:school_mentor/tutorialButton.dart';

class DateSheetDetailPage extends StatefulWidget {
  const DateSheetDetailPage({super.key});

  @override
  State<DateSheetDetailPage> createState() => _DateSheetDetailPageState();
}

class _DateSheetDetailPageState extends State<DateSheetDetailPage> {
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
                  child: DateSheetDetailCard(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
