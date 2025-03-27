// ignore_for_file: camel_case_types, library_private_types_in_public_api, use_key_in_widget_constructors, non_constant_identifier_names

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/_buildDropdown.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/teacherModule/Academics/lessonplan/LessonPlanhome.dart';

class LessonPlanTabs extends StatefulWidget {
  @override
  _LessonPlanTabsState createState() => _LessonPlanTabsState();
}

class _LessonPlanTabsState extends State<LessonPlanTabs> {
  String? selectedClass = '';
  String? selectedSubject = '';
  String? selectedsection = '';
  late String ClassLabel;
  late String SubjectLabel;
  late List<Map<String, dynamic>> sectionList;
  late List<Map<String, dynamic>> Classlist;
  late List<Map<String, dynamic>> SubjectList;
  bool isLoadingClasses = false;
  bool isLoadingSubjects = false;

  int selectedIndex = 0;
  @override
  void initState() {
    super.initState();
    ClassLabel = 'Select Class';
    SubjectLabel = 'Select Subject';
    Classlist = [];
    SubjectList = [];
    selectedsection = '';
    fetchClasses();
  }

  Future<void> fetchClasses() async {
    setState(() {
      isLoadingClasses = true;
    });

    final Uri apiUrl = Uri.parse(
        '${ServerUser().baseUrl}/api/launchsetup/${ServerUser().userId}/class/');
    final response = await http.get(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
      },
    );

    setState(() {
      isLoadingClasses = false;
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        Classlist = data['results']
            .map<Map<String, String>>((item) => {
                  'id': item['id'].toString(),
                  'name': item['name'].toString(),
                })
            .toList();
      }
    });
  }

  Future<void> fetchSectionsAndSubjects(String classId) async {
    setState(() {
      isLoadingSubjects = true;
      sectionList = [];
      SubjectList = [];
      selectedSubject = null;
      SubjectLabel = 'Select Subject';
    });

    final Uri apiUrl = Uri.parse(
        '${ServerUser().baseUrl}/api/launchsetup/${ServerUser().userId}/class/$classId/');
    final response = await http.get(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data.containsKey('section') && data['section'] is List) {
        List<Map<String, String>> sectionData = [];

        setState(() {
          sectionList = (data['section'] as List)
              .map<Map<String, String>>((item) => {
                    'id': item['id'].toString(),
                    'name': item['name'].toString()
                  })
              .toList();

          sectionData = List.from(sectionList); // Store section data
        });

        await fetchSubjectsForSections(sectionData);
      } else {
        setState(() {
          isLoadingSubjects = false;
          sectionList = [];
        });
        print('Error: "section" key is missing or null in API response.');
      }
    } else {
      setState(() {
        isLoadingSubjects = false;
      });
      print(
          'Error: Failed to fetch sections. Status code: ${response.statusCode}');
    }
  }

  Future<void> fetchSubjectsForSections(
      List<Map<String, String>> sectionData) async {
    List<Map<String, String>> allSubjects = [];

    for (var section in sectionData) {
      String sectionId = section['id']!;
      String sectionName = section['name']!; // Get section name

      final Uri apiUrl = Uri.parse(
          '${ServerUser().baseUrl}/api/launchsetup/${ServerUser().userId}/syllabus/?section=$sectionId');
      final response = await http.get(
        apiUrl,
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        allSubjects.addAll((data['results'] as List)
            .map<Map<String, String>>((item) => {
                  'id': item['id'].toString(),
                  'name': '${item['name']} ($sectionName)',
                  'sectionId': sectionId,
                })
            .toList());
      }
    }

    // Remove duplicate subjects if any
    // List<Map<String, String>> uniqueSubjects = allSubjects
    //     .toSet()
    //     .toList(); // Converts to Set to remove duplicates and then back to List

    setState(() {
      SubjectList = allSubjects;
      isLoadingSubjects = false;
    });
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
          _buildFirstTermContent(),
        ],
      ),
    );
  }

  Widget _buildFirstTermContent() {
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
                buildDropdownField(
                  context: context,
                  labelText: ClassLabel,
                  value: selectedClass,
                  items: Classlist.map((classItem) => DropdownMenuItem<String>(
                        value: classItem['id'],
                        child: Text(
                          classItem['name']!,
                          style: const TextStyle(color: Colors.white),
                        ),
                      )).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedClass = value;
                      ClassLabel = Classlist.firstWhere(
                          (item) => item['id'] == value)['name']!;

                      fetchSectionsAndSubjects(value!);
                    });
                  },
                  isLoading: isLoadingClasses,
                  noDataMessage: 'No Class Available',
                ),
                buildDropdownField(
                  context: context,
                  labelText: SubjectLabel,
                  value: selectedSubject,
                  items: SubjectList.map((subject) => DropdownMenuItem<String>(
                        value: subject['id'],
                        child: Text(
                          subject['name']!,
                          style: const TextStyle(color: Colors.white),
                        ),
                      )).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedSubject = value;
                      selectedsection = SubjectList.firstWhere(
                          (item) => item['id'] == value)['sectionId']!;
                      SubjectLabel = SubjectList.firstWhere(
                          (item) => item['id'] == value)['name']!;
                    });
                  },
                  isLoading: isLoadingSubjects,
                  noDataMessage: 'No Subject Available',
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
              text: 'Next',
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LessonPlanHome(
                        section_id: selectedsection,
                        calss_id: selectedClass,
                        syllabus_id: selectedSubject,
                      ),
                    ));
              }),
          const SizedBox(
            height: 20,
          )
        ],
      ),
    );
  }
}
