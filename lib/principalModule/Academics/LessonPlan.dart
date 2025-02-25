// ignore_for_file: camel_case_types, library_private_types_in_public_api, use_key_in_widget_constructors, non_constant_identifier_names

import 'dart:convert';
import 'package:school_mentor/ServerUser.dart';
import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/Academics/lessonplan/LessonPlanhome.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:http/http.dart' as http;

class LessonPlanTabs extends StatefulWidget {
  LessonPlanTabs({
    super.key,
  });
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
  final List<String> LessonPlan_tab = [
    'First Term',
    '2nd Term',
  ];
  int selectedIndex = 0;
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
              _buildFirstTermContent(),
              _build2ndTermContent(),
            ]),
          ),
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
          SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: const Color.fromRGBO(93, 216, 208, 0.1),
                        borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.all(4),
                    width: MediaQuery.of(context).size.width * 0.3,
                    height: 80,
                    child: const Center(
                        child: Text(
                      'Slot\n01',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(93, 216, 208, 1)),
                    )),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: const Color.fromRGBO(255, 115, 115, 0.09),
                        borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.all(4),
                    width: MediaQuery.of(context).size.width * 0.3,
                    height: 80,
                    child: const Center(
                        child: Text(
                      'Slot\n01',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(255, 115, 115, 1)),
                    )),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: const Color.fromRGBO(78, 116, 249, 0.1),
                        borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.all(4),
                    width: MediaQuery.of(context).size.width * 0.3,
                    height: 80,
                    child: const Center(
                        child: Text(
                      'Slot\n01',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(78, 116, 249, 1)),
                    )),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: const Color.fromRGBO(93, 216, 208, 0.09),
                        borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.all(4),
                    width: MediaQuery.of(context).size.width * 0.3,
                    height: 80,
                    child: const Center(
                        child: Text(
                      'Slot\n01',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(93, 216, 208, 1)),
                    )),
                  ),
                ],
              )),
          const SizedBox(
            height: 8,
          ),
          const Row(
            children: [
              Icon(
                (Icons.info),
                color: Color.fromRGBO(117, 129, 143, 1),
                size: 20,
              ),
              Text(
                'Each Slot Contains 4 Working Weeks',
                style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color.fromRGBO(111, 111, 121, 1)),
              ),
            ],
          ),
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
                  labelText: ClassLabel,
                  value: selectedClass,
                  items: Classlist.map((classItem) => DropdownMenuItem<String>(
                        value: classItem['id'],
                        child: Text(classItem['name']!),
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
                _buildDropdownField(
                  labelText: SubjectLabel,
                  value: selectedSubject,
                  items: SubjectList.map((subject) => DropdownMenuItem<String>(
                        value: subject['id'],
                        child: Text(subject['name']!),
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
          const Row(
            children: [
              Icon(
                (Icons.info),
                color: Color.fromRGBO(117, 129, 143, 1),
                size: 20,
              ),
              Expanded(
                child: Text(
                  'Lesson Plans For This Subject In Each Slot are = 28',
                  style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color.fromRGBO(111, 111, 121, 1)),
                ),
              ),
            ],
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
                        calss_id: selectedClass,
                        syllabus_id: selectedSubject,
                        section_id: selectedsection,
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

  Widget _build2ndTermContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(
            height: 8,
          ),
          SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        color: const Color.fromRGBO(93, 216, 208, 0.1),
                        borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.all(4),
                    width: MediaQuery.of(context).size.width * 0.3,
                    height: 80,
                    child: const Center(
                        child: Text(
                      'Slot\n01',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(93, 216, 208, 1)),
                    )),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: const Color.fromRGBO(255, 115, 115, 0.09),
                        borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.all(4),
                    width: MediaQuery.of(context).size.width * 0.3,
                    height: 80,
                    child: const Center(
                        child: Text(
                      'Slot\n01',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(255, 115, 115, 1)),
                    )),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: const Color.fromRGBO(78, 116, 249, 0.1),
                        borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.all(4),
                    width: MediaQuery.of(context).size.width * 0.3,
                    height: 80,
                    child: const Center(
                        child: Text(
                      'Slot\n01',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(78, 116, 249, 1)),
                    )),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: const Color.fromRGBO(93, 216, 208, 0.09),
                        borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.all(4),
                    width: MediaQuery.of(context).size.width * 0.3,
                    height: 80,
                    child: const Center(
                        child: Text(
                      'Slot\n01',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(93, 216, 208, 1)),
                    )),
                  ),
                ],
              )),
          const SizedBox(
            height: 8,
          ),
          const Row(
            children: [
              Icon(
                (Icons.info),
                color: Color.fromRGBO(117, 129, 143, 1),
                size: 20,
              ),
              Text(
                'Each Slot Contains 4 Working Weeks',
                style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color.fromRGBO(111, 111, 121, 1)),
              ),
            ],
          ),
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
                  labelText: ClassLabel,
                  value: selectedClass,
                  items: Classlist.map((classItem) => DropdownMenuItem<String>(
                        value: classItem['id'],
                        child: Text(classItem['name']!),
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
                _buildDropdownField(
                  labelText: SubjectLabel,
                  value: selectedSubject,
                  items: SubjectList.map((subject) => DropdownMenuItem<String>(
                        value: subject['id'],
                        child: Text(subject['name']!),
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
          const Row(
            children: [
              Icon(
                (Icons.info),
                color: Color.fromRGBO(117, 129, 143, 1),
                size: 20,
              ),
              Expanded(
                child: Text(
                  'Lesson Plans For This Subject In Each Slot are = 28',
                  style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color.fromRGBO(111, 111, 121, 1)),
                ),
              ),
            ],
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

  Widget _buildDropdownField({
    required String labelText,
    required String? value,
    required List<DropdownMenuItem<String>> items,
    required Function(String?) onChanged,
    required bool isLoading,
    required String noDataMessage,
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
          child: isLoading
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : DropdownButtonFormField<String>(
                  value:
                      value != null && items.any((item) => item.value == value)
                          ? value
                          : null,
                  isExpanded: true,
                  dropdownColor: const Color.fromARGB(150, 255, 255, 255),
                  decoration: const InputDecoration.collapsed(hintText: ''),
                  icon: const Icon(Icons.keyboard_arrow_down_rounded,
                      color: Colors.black),
                  hint: Text(
                    // Set hint to show when nothing is chosen
                    labelText,
                    style: const TextStyle(
                        fontSize: 18, color: Color.fromARGB(255, 77, 74, 74)),
                  ),
                  items: items.isEmpty
                      ? [
                          DropdownMenuItem(
                            value: null,
                            child: Text(
                              noDataMessage,
                              style: const TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                          )
                        ]
                      : items,
                  onChanged: onChanged,
                ),
        ),
      ),
    );
  }
}
