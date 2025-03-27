// ignore_for_file: non_constant_identifier_names, library_private_types_in_public_api, avoid_print

import 'package:flutter/material.dart';
import 'package:school_mentor/_buildDropdown.dart';
import 'package:school_mentor/principalModule/syllabus/syllabusDetialpage.dart';
import 'package:school_mentor/roundButton.dart';

class syllabusTab extends StatefulWidget {
  const syllabusTab({super.key});

  @override
  _syllabusTabState createState() => _syllabusTabState();
}

class _syllabusTabState extends State<syllabusTab> {
  late String selectedClass;
  late String selectedSection;
  late String selectedTerm;
  late String selectedassesment;
  late String ClassLabel;
  late String SectionLabel;
  late String TermLabel;
  late String assesmentlabel;
  late List<String> Class;
  late List<String> Section;
  late List<String> Term;
  late List<String> assesment;
  bool isloading = false;
  @override
  void initState() {
    super.initState();
    selectedClass = 'Class';
    selectedSection = 'Section';
    selectedTerm = 'Term';
    selectedassesment = 'assesment';
    ClassLabel = 'Class';
    SectionLabel = 'Section';
    TermLabel = 'Term';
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
    Term = [
      '1st term',
      '2nd term',
      '3rd term',
      '4th term',
    ];
    assesment = [
      '1st month',
      '2nd month',
      '3rd month',
      '4th month',
    ];
    selectedClass = Class.first;
    selectedSection = Section.first;
    selectedTerm = Term.first;
    selectedassesment = assesment.first;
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
            // _buildsyllabusList(
            //     assigmentNo: ' Assigment 1',
            //     EndTime: '11:00am',
            //     StartTime: '09:00am',
            //     day: 'Monday',
            //     Termname: 'English',
            //     date: '01 - Jan - 2024',
            //     onPressed: () {}),
            // _buildsyllabusList(
            //     assigmentNo: ' Assigment 2',
            //     EndTime: '11:00am',
            //     StartTime: '09:00am',
            //     day: 'Monday',
            //     Termname: 'Maths',
            //     date: '01 - Jan - 2024',
            //     onPressed: () {}),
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
                  noDataMessage: 'No Class Available',
                  labelText: 'Class',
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
                  isLoading: isloading,
                  noDataMessage: 'No Section Available',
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
                  onChanged: (value) => setState(() {
                    selectedSection = value!;
                    SectionLabel = value;
                  }),
                ),
                buildDropdownField(
                  context: context,
                  isLoading: isloading,
                  noDataMessage: 'No Term Available',
                  labelText: 'Term',
                  value: selectedTerm.toString(),
                  items: Term.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() {
                    selectedTerm = value!;
                    TermLabel = value;
                  }),
                ),
                buildDropdownField(
                  context: context,
                  isLoading: isloading,
                  noDataMessage: "No Assesment Available",
                  labelText: 'Class',
                  value: selectedassesment,
                  items: assesment.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() {
                    selectedassesment = value!;
                    assesmentlabel = value;
                  }),
                ),
                const SizedBox(height: 20.0),
                RoundedButton(
                    textColor: Colors.black,
                    color: Colors.white,
                    text: 'View Details',
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const syllabusDetailPage(),
                          ));
                    }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
