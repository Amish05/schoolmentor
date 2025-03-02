// ignore_for_file: non_constant_identifier_names, use_key_in_widget_constructors, library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:school_mentor/roundButton.dart';

class ResultsTab extends StatefulWidget {
  @override
  _ResultsTabState createState() => _ResultsTabState();
}

class _ResultsTabState extends State<ResultsTab> {
  late String selectedExamType;

  late String ExamTypeLabel;

  late List<String> ExamType;

  List<Map<String, String?>> generateSampleStudentMarks() {
    return [
      {
        'Subject': 'Maths',
        'TotalMarks': '100',
        'ObtainedMarks': '85',
        'Grade': 'A',
      },
      {
        'Subject': 'Science',
        'TotalMarks': '100',
        'ObtainedMarks': '90',
        'Grade': 'A+',
      },
      {
        'Subject': 'English',
        'TotalMarks': '100',
        'ObtainedMarks': '75',
        'Grade': 'B',
      },
      {
        'Subject': 'UI/UX',
        'TotalMarks': '100',
        'ObtainedMarks': '75',
        'Grade': 'B+',
      },
      {
        'Subject': 'Computer',
        'TotalMarks': '100',
        'ObtainedMarks': '75',
        'Grade': 'A+',
      },
      {
        'Subject': 'Social Science',
        'TotalMarks': '100',
        'ObtainedMarks': '75',
        'Grade': 'A+',
      },
      {
        'Subject': 'Urdu',
        'TotalMarks': '100',
        'ObtainedMarks': '75',
        'Grade': 'A+',
      },
    ];
  }

  @override
  void initState() {
    super.initState();
    selectedExamType = 'Exam Type';
    ExamTypeLabel = 'Exam Type';
    ExamType = [
      'Final year',
      'Mid Term',
    ];
    selectedExamType = ExamType.first;
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, String?>> studentMarks = generateSampleStudentMarks();

    double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      child: SizedBox(
        width: screenWidth * 0.9,
        child: Column(
          children: [
            _buildUploadContent(),
            const SizedBox(
              height: 10,
            ),
            _buildResultsPageTab(studentMarks: studentMarks),
            const SizedBox(
              height: 5,
            ),
            _buildResultContent(
                ObtainGrade: 'A', ObtainMarks: '450', TotalMarks: '500'),
            const SizedBox(
              height: 5,
            ),
            TextButton(
                onPressed: () {
                  print('Download press');
                },
                child: const Text(
                  'Download',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Color.fromRGBO(78, 116, 249, 1),
                  ),
                ))
          ],
        ),
      ),
    );
  }

  Widget _buildResultsPageTab({
    required List<Map<String, String?>> studentMarks,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
            color: const Color.fromRGBO(93, 216, 208, 0.14),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 3.0,
                blurRadius: 5.0,
              )
            ],
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                'Subject',
                // textAlign: TextAlign.start,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color.fromRGBO(93, 216, 208, 1),
                ),
              ),
              Text(
                'Total Marks',
                // textAlign: TextAlign.start,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color.fromRGBO(93, 216, 208, 1),
                ),
              ),
              Text(
                'OB Marks',
                // textAlign: TextAlign.start,
                style: TextStyle(
                  color: Color.fromRGBO(93, 216, 208, 1),
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
              Text(
                'Grade',
                // textAlign: TextAlign.start,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color.fromRGBO(93, 216, 208, 1),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.fromLTRB(
              MediaQuery.of(context).size.width * 0.05, 8, 8, 16),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16.0),
              bottomRight: Radius.circular(16.0),
            ),
            color: Color.fromRGBO(255, 255, 255, 1),
          ),
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 2,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: studentMarks.length,
                  itemBuilder: (context, index) {
                    final mark = studentMarks[index];
                    return Column(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Text(
                            mark['Subject']!,
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const Spacer(),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: studentMarks.length,
                  itemBuilder: (context, index) {
                    final mark = studentMarks[index];
                    return Column(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Text(
                            mark['TotalMarks']!,
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const Spacer(),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: studentMarks.length,
                  itemBuilder: (context, index) {
                    final mark = studentMarks[index];
                    return Column(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Text(
                            mark['ObtainedMarks']!,
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const Spacer(),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: studentMarks.length,
                  itemBuilder: (context, index) {
                    final mark = studentMarks[index];
                    return Column(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 5,
                          ),
                          child: Text(
                            mark['Grade']!,
                            textAlign: TextAlign.left,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildResultContent({
    required String TotalMarks,
    required String ObtainMarks,
    required String ObtainGrade,
  }) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromRGBO(247, 248, 249, 1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 3.0,
            blurRadius: 5.0,
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Total Mark',
                // textAlign: TextAlign.start,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: Color.fromRGBO(91, 76, 65, 1),
                ),
              ),
              Text(
                TotalMarks,
                // textAlign: TextAlign.start,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Color.fromRGBO(91, 76, 65, 1),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Obtained Mark',
                // textAlign: TextAlign.start,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: Color.fromRGBO(91, 76, 65, 1),
                ),
              ),
              Text(
                ObtainMarks,
                // textAlign: TextAlign.start,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Color.fromRGBO(91, 76, 65, 1),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Grade',
                // textAlign: TextAlign.start,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: Color.fromRGBO(91, 76, 65, 1),
                ),
              ),
              Text(
                ObtainGrade,
                // textAlign: TextAlign.start,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Color.fromRGBO(91, 76, 65, 1),
                ),
              ),
            ],
          ),
        ],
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
                  padding: const EdgeInsets.only(top: 10),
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
                        labelTitel: 'Final Year',
                        labelText: 'Exam Type',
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
                    text: 'Load Data ',
                    onPressed: () {
                      print('Load Data');
                    }),
              ],
            ),
          ),
        ],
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
