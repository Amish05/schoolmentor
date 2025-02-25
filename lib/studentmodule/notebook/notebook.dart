// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/tutorialButton.dart';

class NoteBook extends StatefulWidget {
  const NoteBook({super.key});

  @override
  State<NoteBook> createState() => _NoteBookState();
}

class _NoteBookState extends State<NoteBook> {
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
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TutorialButton(),
              _buildNoteBookTab(
                  date: '2024-02-10',
                  done: true,
                  description: 'To feel energetic, fit & healthy ',
                  tabno: '1',
                  topicName: 'Testing Topic'),
              Row(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.04,
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    heightFactor: 1,
                    child: Container(
                      color: const Color.fromARGB(255, 93, 216, 208),
                      height: 40,
                      width: 2,
                    ),
                  ),
                ],
              ),
              _buildNoteBookTab(
                  done: false,
                  date: '2024-02-10',
                  description: 'To feel energetic, fit & healthy ',
                  tabno: '2',
                  topicName: 'Drill'),
              const SizedBox(
                height: 40,
              ),
              _buildNoteBookTab(
                  done: false,
                  date: '2024-02-10',
                  description: 'To feel energetic, fit & healthy ',
                  tabno: '3',
                  topicName: 'Plank'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNoteBookTab({
    required String tabno,
    required String topicName,
    required String description,
    required String date,
    required var done,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.0),
                color: done
                    ? const Color.fromARGB(255, 93, 216, 208)
                    : const Color.fromARGB(255, 204, 206, 207),
              ),
              child: Center(
                  child: Text(
                tabno,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: done ? Colors.white : Colors.black,
                  height: 2,
                ),
              )),
            ),
            const SizedBox(width: 8.0),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  topicName,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Colors.black,
                    height: 2,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color.fromARGB(255, 137, 149, 163),
                    height: 2,
                  ),
                ),
              ],
            ),
          ],
        ),
        Expanded(
          child: Text(
            date,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 10,
              color: Color.fromARGB(255, 137, 149, 163),
              height: 2,
            ),
          ),
        ),
      ],
    );
  }
}
