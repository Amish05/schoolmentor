// ignore_for_file: camel_case_types, library_private_types_in_public_api, file_names, non_constant_identifier_names, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/principalModule/timetable/timetable.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:school_mentor/ServerUser.dart';

class timeTableforClass extends StatefulWidget {
  const timeTableforClass({
    Key? key,
  }) : super(key: key);

  @override
  _timeTableforClassState createState() => _timeTableforClassState();
}

class _timeTableforClassState extends State<timeTableforClass> {
  late String selectedClass;
  late String selectedSection;
  late String classLabel;
  late String sectionLabel;
  late List<Map<String, String>> classes;
  late List<Map<String, String>> sections;
  bool isLoadingClasses = false;
  bool isLoadingSections = false;

  @override
  void initState() {
    super.initState();
    selectedClass = '';
    selectedSection = '';
    classLabel = 'Select Class';
    sectionLabel = 'Select Section';
    classes = [];
    sections = [];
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

  @override
  Widget build(BuildContext context) {
    // double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Time Table',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(15.0),
              child: TutorialButton(),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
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
                            labelTitel: 'Select Class',
                            labelText: classLabel,
                            value: classes
                                    .map((e) => e['name'])
                                    .contains(selectedClass)
                                ? selectedClass
                                : null,
                            items: classes
                                .map((classItem) => DropdownMenuItem<String>(
                                      value: classItem['name'],
                                      child: Text(
                                        classItem['name']!,
                                        style: const TextStyle(
                                            fontSize: 18,
                                            color: Color.fromARGB(
                                                255, 77, 74, 74)),
                                      ),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedClass = value!;
                                classLabel = value;
                                selectedSection = '';
                                sectionLabel = 'Select Section';
                                fetchSections(classes.firstWhere((classItem) =>
                                    classItem['name'] == value)['id']!);
                              });
                            },
                            isLoading: isLoadingClasses,
                          ),
                          _buildDropdownField(
                            labelTitel: 'Select Section',
                            labelText: sectionLabel,
                            value: sections
                                    .map((e) => e['name'])
                                    .contains(selectedSection)
                                ? selectedSection
                                : null,
                            items: sections
                                .map((sectionItem) => DropdownMenuItem<String>(
                                      value: sectionItem['name'],
                                      child: Text(
                                        sectionItem['name']!,
                                        style: const TextStyle(
                                            fontSize: 18,
                                            color: Color.fromARGB(
                                                255, 77, 74, 74)),
                                      ),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedSection = value!;
                                sectionLabel = value;
                              });
                            },
                            isLoading: isLoadingSections,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20.0),
                    RoundedButton(
                      textColor: Colors.white,
                      color: const Color.fromARGB(255, 78, 116, 249),
                      text: 'Continue',
                      onPressed: () {
                        // final selectedSectionId = sections.firstWhere((section) => section['name'] == selectedSection)['id'];
                        if (selectedClass.isEmpty || selectedSection.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please select class and section.'),
                            ),
                          );
                        } else {
                          final selectedSectionId = sections.firstWhere(
                              (section) =>
                                  section['name'] == selectedSection)['id'];
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TimeTable(
                                sectionId: selectedSectionId,
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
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
