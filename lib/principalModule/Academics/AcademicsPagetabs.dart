// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, file_names, prefer_final_fields

import 'package:flutter/material.dart';
// import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/principalModule/Academics/LessonPlan.dart';
import 'package:school_mentor/principalModule/Academics/Submisssion/Submissionhome.dart';
import 'package:school_mentor/principalModule/Academics/calendars/Calendershome.dart';

class AcademicsPagetabs extends StatefulWidget {
 
  const AcademicsPagetabs(
      {super.key,});

  @override
  _AcademicsPagetabsState createState() => _AcademicsPagetabsState();
}

class _AcademicsPagetabsState extends State<AcademicsPagetabs> {
  PageController _pageController = PageController();

  final List<String> Academics_tab = [
    'Lesson Plans',
    'Submissions',
    'Calendars',
  ];
 
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: Academics_tab.asMap().entries.map((entry) {
              int index = entry.key;
              String syllabusValue = entry.value;
              return GestureDetector(
                onTap: () {
                  setState(() => selectedIndex = index);
                  _pageController.animateToPage(index,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut);
                },
                child: Column(
                  children: [
                    Text(
                      syllabusValue,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          color: selectedIndex == index
                              ? Colors.blue
                              : const Color.fromARGB(255, 117, 129, 143),
                          fontWeight: FontWeight.w400),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      height: 2,
                      width: screenWidth * 0.3,
                      color: selectedIndex == index
                          ? Colors.blue
                          : const Color.fromARGB(255, 117, 129, 143),
                    )
                  ],
                ),
              );
            }).toList(),
          ),
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
              children: [
             const   LessonPlanTabs(
                ),
                SubmissionHome(),
                CalendersHome(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
