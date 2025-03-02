// ignore_for_file: non_constant_identifier_names, library_private_types_in_public_api, avoid_print

import 'package:flutter/material.dart';
import 'package:school_mentor/roundButton.dart';
import 'dart:math';

class DateSheetTab extends StatefulWidget {
  const DateSheetTab({super.key});

  @override
  _DateSheetTabState createState() => _DateSheetTabState();
}

class _DateSheetTabState extends State<DateSheetTab> {
  late String selectedClass;
  late String selectedSection;
  late String selectedExamType;
  late String ClassLabel;
  late String SectionLabel;
  late String ExamTypeLabel;
  late List<String> Class;
  late List<String> Section;
  late List<String> ExamType;

  List<Map<String, String>> dateSheetList = [];

  @override
  void initState() {
    super.initState();
    selectedClass = 'Class';
    selectedSection = 'Section';
    selectedExamType = 'ExamType';
    ClassLabel = 'Class';
    SectionLabel = 'Section';
    ExamTypeLabel = 'ExamType';
    Class = [
      'Class 1',
      'Class 2',
      'Class 3',
      'Class 4',
      'Class 5',
      'Class 6',
    ];

    Section = [
      'A',
      'B',
      'C',
      'D',
      'E',
    ];
    ExamType = [
      'Exam 1',
      'Exam 2',
      'Exam 3',
      'Exam 4',
      'Exam 5',
      'Exam 6',
    ];
    selectedClass = Class.first;
    selectedSection = Section.first;
    selectedExamType = ExamType.first;
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: SizedBox(
        width: screenWidth * 0.9,
        child: Column(
          children: [
            _buildUploadContent(),
            for (var dateSheet in dateSheetList)
              _buildDateSheetList(
                assigmentNo: dateSheet['assigmentNo']!,
                EndTime: dateSheet['EndTime']!,
                StartTime: dateSheet['StartTime']!,
                day: dateSheet['day']!,
                ExamTypename: dateSheet['ExamTypename']!,
                date: dateSheet['date']!,
                onPressed: () {},
              ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color.fromARGB(255, 255, 255, 255),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color.fromARGB(255, 17, 50, 105),
                        Color.fromARGB(255, 100, 51, 221),
                        Color.fromARGB(255, 91, 26, 153),
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildDropdownField(
                        labelTitel: 'Pre-1',
                        labelText: 'Class',
                        value: selectedClass,
                        items: Class,
                        onChanged: (value) => setState(() {
                          selectedClass = value!;
                          ClassLabel = value;
                        }),
                      ),
                      _buildDropdownField(
                        labelTitel: 'A',
                        labelText: 'Section',
                        value: selectedSection.toString(),
                        items: Section,
                        onChanged: (value) => setState(() {
                          selectedSection = value!;
                          SectionLabel = value;
                        }),
                      ),
                      _buildDropdownField(
                        labelTitel: 'Final Year',
                        labelText: 'ExamType',
                        value: selectedExamType.toString(),
                        items: ExamType,
                        onChanged: (value) => setState(() {
                          selectedExamType = value!;
                          ExamTypeLabel = value;
                        }),
                      ),
                      const SizedBox(height: 20.0),
                    ],
                  ),
                ),
                const SizedBox(height: 20.0),
                RoundedButton(
                  textColor: Colors.white,
                  color: const Color.fromARGB(255, 78, 116, 249),
                  text: 'Load Data',
                  onPressed: () {
                    setState(() {
                      dateSheetList = _generateDateSheetList();
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, String>> _generateDateSheetList() {
    List<Map<String, String>> newList = [];
    var rng = Random();
    for (int i = 1; i <= 3; i++) {
      newList.add({
        'assigmentNo': 'Assignment $i',
        'EndTime': '${rng.nextInt(12) + 1}:00 ${rng.nextBool() ? 'AM' : 'PM'}',
        'StartTime':
            '${rng.nextInt(12) + 1}:00 ${rng.nextBool() ? 'AM' : 'PM'}',
        'day': [
          'Monday',
          'Tuesday',
          'Wednesday',
          'Thursday',
          'Friday'
        ][rng.nextInt(5)],
        'ExamTypename': [
          'English',
          'Maths',
          'Science',
          'History',
          'Geography'
        ][rng.nextInt(5)],
        'date': '${rng.nextInt(28) + 1} - ${[
          'Jan',
          'Feb',
          'Mar',
          'Apr',
          'May'
        ][rng.nextInt(5)]} - 2024',
      });
    }
    return newList;
  }

  Widget _buildDateSheetList({
    required String assigmentNo,
    required VoidCallback onPressed,
    required String day,
    required String EndTime,
    required String StartTime,
    required String ExamTypename,
    required String date,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromARGB(255, 247, 248, 249),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 5,
              blurRadius: 20,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              assigmentNo,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: Colors.black,
                height: 2,
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromARGB(255, 247, 248, 249),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 5,
                    blurRadius: 20,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        date,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                      const Text(
                        'ExamType',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                      const Text(
                        'Start Time',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                      const Text(
                        'End Time',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        day,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                      Text(
                        ExamTypename,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                      Text(
                        StartTime,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                      Text(
                        EndTime,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String labelTitel,
    required String labelText,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      height: 52,
      width: MediaQuery.of(context).size.width * 0.9,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color.fromARGB(150, 255, 255, 255),
      ),
      child: Center(
        child: Padding(
          padding:
              const EdgeInsets.only(top: 8, left: 10, right: 10, bottom: 8),
          child: DropdownButtonFormField<String>(
            value: value,
            isExpanded: true,
            dropdownColor: const Color.fromARGB(150, 255, 255, 255),
            decoration: const InputDecoration.collapsed(hintText: ''),
            icon: const Icon(Icons.keyboard_arrow_down_rounded,
                color: Colors.white),
                hint: Text(
                    // Set hint to show when nothing is chosen
                    labelText,
                    style: const TextStyle(
                        fontSize: 18, color: Color.fromARGB(255, 77, 74, 74)),
                  ),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(color: Colors.black),
                ),
              );
            }).toList(),
            onChanged: items.isNotEmpty ? onChanged : null,
          ),
        ),
      ),
    );
  }
}
