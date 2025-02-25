// ignore_for_file: camel_case_types, library_private_types_in_public_api, use_key_in_widget_constructors, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:school_mentor/principalModule/calender/calender.dart';
import 'package:school_mentor/roundButton.dart';

class SubmissionHome extends StatefulWidget {
  @override
  _SubmissionHomeState createState() => _SubmissionHomeState();
}

class _SubmissionHomeState extends State<SubmissionHome> {
  late String selectedGrade;
  late String selectedTeacher;
  late String TeacherLabel;
  late String GradeLabel;
  late List<String> Teacher;
  late List<String> Grade;
  late String selectedSection;
  late String SectionLabel;
  late List<String> Section;
  late String datefrom;
  late String dateTo;
  final List<String> LessonPlan_tab = [
    'Grade Wise',
    'Teacher Wise',
  ];
  int selectedIndex = 0;

  void _showPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: MediaQuery.of(context).size.width * 0.3,
                height: 41.5,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('images/logowithtitel.png'),
                      fit: BoxFit.fitWidth),
                ),
              ),
              const SizedBox(height: 10.0),
              const Text(
                "Notebook",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8.0),
              const Text(
                "To access submission details, you should request your teachers to submit their lesson plans.",
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      "No",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      "Yes",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    DateFormat('MMMM').format(now);

    datefrom = DateFormat('dd-MM-yyyy').format(now);
    dateTo = DateFormat('dd-MM-yyyy').format(now);
    GradeLabel = 'Grade';
    TeacherLabel = 'Teacher';
    SectionLabel = 'Section';
    Grade = [
      'Grade 1',
      'Grade 2',
      'Grade 3',
      'Grade 4',
      'Grade 5',
      'Grade 6',
    ];
    Section = [
      'A',
      'B',
      'C',
      'D',
      'E',
    ];
    Teacher = [
      'Ali',
      'Ahmed',
      'Umer',
      'Basit',
    ];
    selectedTeacher = Teacher.first;
    selectedGrade = Grade.first;
    selectedSection = Section.first;
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      width: screenWidth * 0.9,
      height: screenHeight * 0.72,
      child: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: LessonPlan_tab.asMap().entries.map((entry) {
              int index = entry.key;
              String LessonPlanValue = entry.value;
              return GestureDetector(
                onTap: () => setState(() => selectedIndex = index),
                child: Container(
                  height: 59,
                  width: screenWidth * 0.4,
                  decoration: BoxDecoration(
                      color: selectedIndex == index
                          ? const Color.fromRGBO(78, 116, 249, 1)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: Text(
                      LessonPlanValue,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          color: selectedIndex == index
                              ? Colors.white
                              : Colors.black,
                          fontWeight: FontWeight.w400,
                          fontSize: 14),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          Expanded(
            child: IndexedStack(index: selectedIndex, children: [
              _buildGradeWiseContent(),
              _buildTeacherWiseContent(),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildGradeWiseContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(
            height: 8,
          ),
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
                  labelText: 'Grade',
                  value: selectedGrade.toString(),
                  items: Grade,
                  onChanged: (value) => setState(() {
                    selectedGrade = value!;
                    GradeLabel = value;
                  }),
                ),
                _buildDropdownField(
                  labelText: 'Section',
                  value: selectedSection.toString(),
                  items: Section,
                  onChanged: (value) => setState(() {
                    selectedSection = value!;
                    SectionLabel = value;
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          RoundedButton(
            textColor: Colors.white,
            color: const Color.fromRGBO(78, 116, 249, 1),
            text: 'View Submissions',
            onPressed: () => _showPopup(context),
          ),
          const SizedBox(
            height: 20,
          )
        ],
      ),
    );
  }

  Widget _buildTeacherWiseContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(
            height: 8,
          ),
          _buildSelectLeaveDates(),
          const SizedBox(
            height: 8,
          ),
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
            child: _buildDropdownField(
              labelText: 'Teacher',
              value: selectedTeacher.toString(),
              items: Teacher,
              onChanged: (value) => setState(() {
                selectedTeacher = value!;
                TeacherLabel = value;
              }),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          RoundedButton(
            textColor: Colors.white,
            color: const Color.fromRGBO(78, 116, 249, 1),
            text: 'View Submissions',
            onPressed: () => _showPopup(context),
          ),
          const SizedBox(
            height: 20,
          )
        ],
      ),
    );
  }

  Widget _buildSelectLeaveDates() {
    return Column(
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 15.0),
                child: Text(
                  'Select Leave Dates',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Color.fromRGBO(255, 255, 255, 1),
                    height: 2,
                  ),
                ),
              ),
              Container(
                height: 52,
                width: MediaQuery.of(context).size.width * 0.9,
                margin:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color.fromARGB(150, 255, 255, 255),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0, top: 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'From',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 10,
                              color: Color.fromRGBO(255, 255, 255, 1),
                              height: 2,
                            ),
                          ),
                          Text(
                            datefrom,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(255, 255, 255, 1),
                              height: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return Dialog(
                              child: SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.42,
                                child: YearlyCalendar(
                                  onDateSelected: (day, month, year) {
                                    setState(() {
                                      datefrom = '$day-$month-$year';
                                    });
                                    Navigator.of(context).pop();
                                  },
                                  events: [], // Pass your list of events here
                                ),
                              ),
                            );
                          },
                        );
                      },
                      icon: Image.asset('images/calendar.png'),
                    )
                  ],
                ),
              ),
              Container(
                height: 52,
                width: MediaQuery.of(context).size.width * 0.9,
                margin:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color.fromARGB(150, 255, 255, 255),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0, top: 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'To',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 10,
                              color: Color.fromRGBO(255, 255, 255, 1),
                              height: 2,
                            ),
                          ),
                          Text(
                            dateTo,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(255, 255, 255, 1),
                              height: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return Dialog(
                              child: SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.42,
                                child: YearlyCalendar(
                                  onDateSelected: (day, month, year) {
                                    setState(() {
                                      dateTo = '$day-$month-$year';
                                    });
                                    Navigator.of(context).pop();
                                  },
                                  events: [], // Pass your list of events here
                                ),
                              ),
                            );
                          },
                        );
                      },
                      icon: Image.asset('images/calendar.png'),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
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
          padding: const EdgeInsets.only(top: 8, left: 10, right: 10, bottom: 8),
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
            items: items
                .map((item) => DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(
                            fontFamily: 'Poppins', color: Colors.black),
                      ),
                    ))
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }
}
