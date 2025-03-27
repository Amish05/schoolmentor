// ignore_for_file: camel_case_types, avoid_print, prefer_typing_uninitialized_variables, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:school_mentor/studentmodule/HomeWork/Homework.dart';
import 'package:school_mentor/studentmodule/MyLeave/myleavehome.dart';
import 'package:school_mentor/studentmodule/NoticeBoard/NoticeBoard.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/studentmodule/Suggestions/Suggestions.dart';
import 'package:school_mentor/studentmodule/attendance/attendance.dart';
import 'package:school_mentor/studentmodule/datesheet/datesheet.dart';
import 'package:school_mentor/studentmodule/esential/academic_operations_card1.dart';
import 'package:school_mentor/studentmodule/fee/FeePage.dart';
import 'package:school_mentor/studentmodule/notebook/notebook.dart';
import 'package:school_mentor/studentmodule/quiz/quizhome.dart';
import 'package:school_mentor/studentmodule/result/results.dart';
import 'package:school_mentor/studentmodule/siblings/Siblings.dart';
import 'package:school_mentor/studentmodule/syllabus/syllabus.dart';
import 'package:school_mentor/studentmodule/timetable/timeTabelforClass.dart';

class academic_operations extends StatefulWidget {
   final StudentUserdata studentData;
  const academic_operations({
    Key? key,
    required this.studentData,

  }) : super(key: key);

  @override
  State<academic_operations> createState() => _academic_operationsState();
}

class _academic_operationsState extends State<academic_operations> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            "Academic Operations",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 20),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(255, 255, 255, 255),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 3,
                blurRadius: 20,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Noman Afzal',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    'Pre-1',
                    style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color: Color.fromARGB(255, 130, 130, 130)),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Siblings(),
                      ));
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all<Color>(
                      const Color.fromARGB(255, 93, 216, 208)),
                  shadowColor: WidgetStateProperty.all<Color>(
                      const Color.fromARGB(51, 34, 205, 174)),
                ),
                child: const Text(
                  'Switch Siblings',
                  style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Color.fromARGB(255, 255, 255, 255)),
                ),
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            homecard(
              imageaddrerss: 'images/Attendance.png',
              text: 'Attendance',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>  AttendancePage(studentData: widget.studentData,),
                    ));
              },
            ),
            homecard(
              imageaddrerss: 'images/DateSheet.png',
              text: 'Date Sheet',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const dateSheet(),
                    ));
              },
            ),
            homecard(
              imageaddrerss: 'images/NoteBook.png',
              text: 'Note Book',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NoteBook(),
                    ));
              },
            ),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            homecard(
              imageaddrerss: 'images/MyResults.png',
              text: 'My Results',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ResultsPage(),
                    ));
              },
            ),
            homecard(
              imageaddrerss: 'images/NoticeBoard.png',
              text: 'Notice Board',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NoticeBoard(
                      ),
                    ));
              },
            ),
            homecard(
              imageaddrerss: 'images/Fee.png',
              text: 'Fee',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FeePage(
                        studentData: widget.studentData,
                      ),
                    ));
              },
            ),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color.fromARGB(255, 255, 255, 255)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const QuizHome(),
                      ));
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color.fromARGB(255, 136, 147, 251),
                        Color.fromARGB(255, 148, 139, 246),
                        Color.fromARGB(255, 166, 137, 233),
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const SizedBox(
                                width: 10,
                              ),
                              Image.asset('images/quiz.png'),
                              const SizedBox(
                                width: 5,
                              ),
                              const Text(
                                'Quiz',
                                style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                    color: Color.fromARGB(255, 255, 255, 255)),
                              ),
                            ],
                          ),
                          Image.asset('images/home_arrow.png')
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          'Wonderful challenge happens this we..',
                          style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromARGB(255, 255, 255, 255)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  Align(
                    alignment: Alignment.centerLeft,
                    widthFactor: 0.8,
                    child: CircleAvatar(
                      backgroundImage: AssetImage('images/cirlular.png'),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    widthFactor: 0.8,
                    child: CircleAvatar(
                      backgroundImage: AssetImage('images/cirlular.png'),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    widthFactor: 0.8,
                    child: CircleAvatar(
                      backgroundImage: AssetImage('images/cirlular.png'),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    widthFactor: 0.8,
                    child: CircleAvatar(
                      backgroundImage: AssetImage('images/cirlular.png'),
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Others',
                    style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Color.fromARGB(255, 4, 3, 1)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            homecard(
              imageaddrerss: 'images/MyLeaves.png',
              text: 'My Leaves',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MyLeaveHome(),
                    ));
              },
            ),
            homecard(
              imageaddrerss: 'images/TimeTable.png',
              text: 'Time Table',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => timeTableforClass(
                        SectionId: widget.studentData.Section_id,
                      ),
                    ));
              },
            ),
            homecard(
              imageaddrerss: 'images/Suggestions.png',
              text: 'Suggestions',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Suggestions(),
                    ));
              },
            ),
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            homecard(
              imageaddrerss: 'images/Siblings.png',
              text: 'Siblings',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Siblings(),
                    ));
              },
            ),
            homecard(
              imageaddrerss: 'images/Syllabus.png',
              text: 'Syllabus',
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const syllabus(),
                    ));
              },
            ),
            const SizedBox(
              width: 80,
            )
          ],
        ),
        const SizedBox(
          height: 20,
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HomeWork(
                    studentData: widget.studentData,
                  ),
                ));
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color.fromARGB(255, 236, 176, 205)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image.asset('images/bookHome.png'),
                        const SizedBox(
                          width: 5,
                        ),
                        const Text(
                          'Home Work',
                          style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Color.fromARGB(255, 255, 255, 255)),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Welcome To School Mentor',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Color.fromARGB(255, 255, 255, 255)),
                      ),
                    ),
                  ],
                ),
                Align(
                    alignment: Alignment.bottomCenter,
                    heightFactor: 0.8,
                    child: Image.asset('images/childonchair.png'))
              ],
            ),
          ),
        ),
      ],
    );
  }
}
