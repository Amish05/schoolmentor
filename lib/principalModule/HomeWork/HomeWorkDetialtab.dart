// ignore_for_file: non_constant_identifier_names, library_private_types_in_public_api, avoid_print

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/principalModule/HomeWork/HomeWorkDetial.dart';
import 'package:school_mentor/principalModule/calender/calender.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/ServerUser.dart';

class HomeWorkTab extends StatefulWidget {
  HomeWorkTab({
    super.key,
  });
  @override
  _HomeWorkTabState createState() => _HomeWorkTabState();
}

class _HomeWorkTabState extends State<HomeWorkTab> {
  bool loadDataPressed =
      false; // Variable to track if Load Data button is pressed
  bool isLoadingClasses = false;
  bool isLoadingSections = false;
  bool isLoadingSubject = false;
  late String selectedClass;
  late String selectedSubject;
  late String selectedSection;
  late String ClassLabel;
  late String SubjectLabel;
  late String SectionLabel;
  late List<Map<String, String>> Subject;
  late List<Map<String, String>> classes;
  late List<Map<String, String>> sections;
  late String datefrom;
  List<Map<String, dynamic>> filteredHomework = [];

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();
    datefrom = DateFormat('yyyy-MM-dd').format(now);
    selectedClass = '';
    selectedSection = '';
    selectedSubject = '';
    ClassLabel = 'Select Class';
    SectionLabel = 'Select Section';
    SubjectLabel = 'Select Subject';
    classes = [];
    sections = [];
    Subject = [];
    fetchClasses();
  }

  Future<void> fetchHomeworkForSubject(
      String sectionId, String date, String subjectId) async {
    final Uri apiUrl = Uri.parse(
        '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/homework/?section=$sectionId&date=$date');

    final response = await http.get(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['results'];

      setState(() {
        filteredHomework = results.where((item) {
          return item['syllabus']['id'].toString() == subjectId;
        }).map<Map<String, dynamic>>((item) {
          return {
            'id': item['id'],
            'syllabus': item['syllabus'],
            'title': item['title'],
            'detail': item['detail'],
            'attachemets': item['attachemets'],
            'created_by': item['created_by'],
            'created_at': item['created_at'],
            'updated_at': item['updated_at'],
            'created_by_detail': item['created_by_detail'],
          };
        }).toList();
      });
    } else {
      print("Failed to load homework data");
    }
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

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        classes = data['results']
            .map<Map<String, String>>((item) => {
                  'id': item['id'].toString(),
                  'name': item['name'].toString(),
                })
            .toList();
        isLoadingClasses = false;
      });
    } else {
      setState(() {
        isLoadingClasses = false;
      });
    }
  }

  Future<void> fetchSections(String classId) async {
    setState(() {
      isLoadingSections = true;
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
      setState(() {
        sections = data['section']
            .map<Map<String, String>>((item) => {
                  'id': item['id'].toString(),
                  'name': item['name'].toString(),
                })
            .toList();
        isLoadingSections = false;
      });
    } else {
      setState(() {
        isLoadingSections = false;
      });
    }
  }

  Future<void> fetchSubjects(String SectionId) async {
    setState(() {
      isLoadingSubject = true;
    });

    final Uri apiUrl = Uri.parse(
        '${ServerUser().baseUrl}/api/launchsetup/${ServerUser().userId}/syllabus/?section=$SectionId');
    final response = await http.get(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        Subject = (data['results'] as List)
            .map<Map<String, String>>((item) => {
                  'id': item['id'].toString(),
                  'name': item['name'].toString(),
                })
            .toList();
        isLoadingSubject = false;
      });
    } else {
      setState(() {
        isLoadingSubject = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      width: screenWidth * 0.9,
      child: Column(
        children: [
          _buildUploadContent(),
          const SizedBox(
            height: 10,
          ),
          if (loadDataPressed) _buildSubjectContent(),
        ],
      ),
    );
  }

  Widget _buildUploadContent() {
    return Column(
      children: [
        Container(
          height: 52,
          width: MediaQuery.of(context).size.width * 0.9,
          margin: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color.fromRGBO(244, 245, 246, 0.7),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8.0, top: 2),
                child: Text(
                  datefrom,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color.fromRGBO(48, 48, 49, 1),
                    height: 2,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return Dialog(
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.42,
                          child: YearlyCalendar(
                            onDateSelected: (day, month, year) {
                              setState(() {
                                datefrom = '$year-$month-$day';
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
                labelTitel: 'Select Class',
                labelText: ClassLabel,
                value: classes.map((e) => e['id']).contains(selectedClass)
                    ? selectedClass
                    : null,
                items: classes
                    .map((classItem) => DropdownMenuItem<String>(
                          value: classItem['id']!,
                          child: Text(
                            classItem['name']!,
                            style: const TextStyle(
                                fontSize: 18,
                                color: Color.fromARGB(255, 77, 74, 74)),
                          ),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedClass = value!;
                    ClassLabel = classes.firstWhere(
                        (classItem) => classItem['id'] == value)['name']!;
                    selectedSection = '';
                    SectionLabel = 'Select Section';
                    fetchSections(value);
                  });
                },
                isLoading: isLoadingClasses,
              ),
              _buildDropdownField(
                labelTitel: 'Select Section',
                labelText: SectionLabel,
                value: sections.map((e) => e['id']).contains(selectedSection)
                    ? selectedSection
                    : null,
                items: sections
                    .map((sectionItem) => DropdownMenuItem<String>(
                          value: sectionItem['id']!,
                          child: Text(
                            sectionItem['name']!,
                            style: const TextStyle(
                                fontSize: 18,
                                color: Color.fromARGB(255, 77, 74, 74)),
                          ),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedSection = value!;
                    SectionLabel = sections.firstWhere(
                        (sectionItem) => sectionItem['id'] == value)['name']!;
                  });
                },
                isLoading: isLoadingSections,
              ),
              const SizedBox(height: 10.0),
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 12),
                child: RoundedButton(
                  textColor: Colors.black,
                  color: Colors.white,
                  text: 'View Details',
                  onPressed: () {
                    setState(() {
                      loadDataPressed = true;
                      fetchSubjects(selectedSection);
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubjectContent() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16), color: Colors.white),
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
            child: _buildDropdownField(
              labelTitel: 'Select Subject',
              labelText: SubjectLabel,
              value: Subject.map((e) => e['id']).contains(selectedSubject)
                  ? selectedSubject
                  : null,
              items: Subject.map((SubjectItem) => DropdownMenuItem<String>(
                    value: SubjectItem['id']!,
                    child: Text(
                      SubjectItem['name']!,
                      style: const TextStyle(
                          fontSize: 18, color: Color.fromARGB(255, 77, 74, 74)),
                    ),
                  )).toList(),
              onChanged: (value) {
                setState(() {
                  selectedSubject = value!;
                  SubjectLabel = Subject.firstWhere(
                      (SubjectItem) => SubjectItem['id'] == value)['name']!;
                });
              },
              isLoading: isLoadingSubject,
            ),
          ),
          const SizedBox(height: 10.0),
          RoundedButton(
            textColor: Colors.white,
            color: const Color.fromRGBO(78, 116, 249, 1),
            text: 'Check',
            onPressed: () async {
              setState(() {
                filteredHomework.clear();
              });
              await fetchHomeworkForSubject(
                  selectedSection, datefrom, selectedSubject);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      HomeWorkDetial(filteredHomework: filteredHomework),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String labelTitel,
    required String labelText,
    required String? value,
    required List<DropdownMenuItem<String>> items,
    required Function(String?) onChanged,
    required bool isLoading,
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
              const EdgeInsets.only(top: 8, left: 15, right: 10, bottom: 10),
          child: isLoading
              ? const CircularProgressIndicator(
                  color: Color.fromARGB(255, 93, 216, 208),
                )
              : DropdownButtonFormField<String>(
                  value: value,
                  isExpanded: true,
                  dropdownColor: const Color.fromARGB(211, 255, 255, 255),
                  decoration: const InputDecoration.collapsed(hintText: ''),
                  style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 18,
                      color: Color.fromARGB(255, 77, 74, 74)),
                  icon: const Icon(Icons.keyboard_arrow_down_rounded,
                      color: Colors.white),
                      hint: Text(
                    // Set hint to show when nothing is chosen
                    labelText,
                    style: const TextStyle(
                        fontSize: 18, color: Color.fromARGB(255, 77, 74, 74)),
                  ),
                  items: items,
                  onChanged: items.isNotEmpty ? onChanged : null,
                ),
        ),
      ),
    );
  }
}
