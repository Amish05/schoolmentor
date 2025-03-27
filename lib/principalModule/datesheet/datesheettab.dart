// ignore_for_file: non_constant_identifier_names, library_private_types_in_public_api, avoid_print

import 'package:flutter/material.dart';
import 'package:school_mentor/_buildDropdown.dart';
import 'package:school_mentor/roundButton.dart';

class DateSheetTab extends StatefulWidget {
  const DateSheetTab({super.key});

  @override
  _DateSheetTabState createState() => _DateSheetTabState();
}

class _DateSheetTabState extends State<DateSheetTab> {
  late String selectedClass;
  late String selectedSection;
  late String selectedSubject;
  late String ClassLabel;
  late String SectionLabel;
  late String SubjectLabel;
  late List<String> Class;
  late List<String> Section;
  late List<String> Subject;
  bool isloading = false;
  @override
  void initState() {
    super.initState();
    selectedClass = 'Class';
    selectedSection = 'Section';
    selectedSubject = 'Subject';
    ClassLabel = 'Class';
    SectionLabel = 'Section';
    SubjectLabel = 'Subject';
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
    Subject = [
      'Mathematics',
      'Science',
      'English',
      'History',
      'Geography',
      'Computer Science',
    ];
    selectedClass = Class.first;
    selectedSection = Section.first;
    selectedSubject = Subject.first;
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      child: SizedBox(
        width: screenWidth * 0.9,
        child: Column(
          children: [
            _buildUploadContent(),
            _buildDateSheetList(
                assigmentNo: ' Assigment 1',
                EndTime: '11:00am',
                StartTime: '09:00am',
                day: 'Monday',
                subjectname: 'English',
                date: '01 - Jan - 2024',
                onPressed: () {}),
            _buildDateSheetList(
                assigmentNo: ' Assigment 2',
                EndTime: '11:00am',
                StartTime: '09:00am',
                day: 'Monday',
                subjectname: 'Maths',
                date: '01 - Jan - 2024',
                onPressed: () {}),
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
                      buildDropdownField(
                        context: context,
                        isLoading: isloading,
                        labelText: 'Class',
                        noDataMessage: "No Class Available",
                        value: selectedClass,
                        items: Class.map((String item) {
                          return DropdownMenuItem<String>(
                            value: item,
                            child: Text(
                              item,
                              style: const TextStyle(color: Colors.white),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) => setState(() {
                          selectedClass = value!;
                          ClassLabel = value;
                        }),
                      ),
                      buildDropdownField(
                        context: context,
                        labelText: 'Section',
                        value: selectedSection.toString(),
                        items: Section.map((String item) {
                          return DropdownMenuItem<String>(
                            value: item,
                            child: Text(
                              item,
                              style: const TextStyle(color: Colors.white),
                            ),
                          );
                        }).toList(),
                        isLoading: isloading,
                        noDataMessage: 'No Section Available',
                        onChanged: (value) => setState(() {
                          selectedSection = value!;
                          SectionLabel = value;
                        }),
                      ),
                      buildDropdownField(
                        labelText: 'Subject',
                        value: selectedSubject.toString(),
                        items: Subject.map((String item) {
                          return DropdownMenuItem<String>(
                            value: item,
                            child: Text(
                              item,
                              style: const TextStyle(color: Colors.white),
                            ),
                          );
                        }).toList(),
                        context: context,
                        isLoading: isloading,
                        noDataMessage: 'No Subject Available',
                        onChanged: (value) => setState(() {
                          selectedSubject = value!;
                          SubjectLabel = value;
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
                    text: 'Show Attendance ',
                    onPressed: () {
                      print('Show attendance');
                    }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateSheetList({
    required String assigmentNo,
    required VoidCallback onPressed,
    required String day,
    required String EndTime,
    required String StartTime,
    required String subjectname,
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
                        'Subject',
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
                        subjectname,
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
}
