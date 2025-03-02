// ignore_for_file: camel_case_types, library_private_types_in_public_api, use_key_in_widget_constructors, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:school_mentor/principalModule/Academics/Submisssion/gradewisenotebookpage.dart';
import 'package:school_mentor/principalModule/Academics/Submisssion/teacherwizenotebookpage.dart';
import 'package:school_mentor/principalModule/calender/calender.dart';
import 'package:school_mentor/roundButton.dart';
import 'dart:convert';
import 'package:school_mentor/ServerUser.dart';
import 'package:http/http.dart' as http;

class SubmissionHome extends StatefulWidget {
  @override
  _SubmissionHomeState createState() => _SubmissionHomeState();
}

class _SubmissionHomeState extends State<SubmissionHome> {
  late String selectedTeacher;
  late String TeacherLabel;
  late List<String> Teacher;

  bool isLoadingClasses = false;
  bool isLoadingSections = false;
  bool isLoadingAttendance = false;
  late String selectedClass;
  late String selectedSection;
  late String ClassLabel;
  late String SectionLabel;
  late List<Map<String, String>> classes;
  late List<Map<String, String>> sections;
  late Map<String, List<int>> teacherNotebookMap;
  late String datefrom;
  late String dateTo;
  final List<String> LessonPlan_tab = [
    'Grade Wise',
    'Teacher Wise',
  ];
  int selectedIndex = 0;
  late String NoteBooktypeLabel;
  bool isLoadingNoteBookType = true;
  List<String> NoteBooktype = [];
  List<String> NoteBookName = [];
  String? selectedNoteBooktype;
  bool isLoading = false;
  late List<dynamic> filteredNoteBookIds = [];
  late List notebookdatabyteacher;

  @override
  void initState() {
    super.initState();

    datefrom = '';
    dateTo = '';

    TeacherLabel = 'Select Teacher';
    selectedClass = '';
    selectedSection = '';
    ClassLabel = 'Select Class';
    SectionLabel = 'Select Section';
    selectedTeacher = '';
    teacherNotebookMap = {};
    classes = [];
    filteredNoteBookIds = [];
    notebookdatabyteacher = [];
    sections = [];

    Teacher = [];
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

  Future<void> fetchNoteBooklessonplan() async {
    setState(() {
      isLoading = true;
      isLoadingNoteBookType = true;
    });

    final String apiUrl =
        "${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/notebook/lesson-plan/";
    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data.containsKey('results') && data['results'] is List) {
          List<dynamic> results = data['results'];
          List<dynamic> filteredResults = results.where((item) {
            return item["grade"]["id"].toString() == selectedClass &&
                item["section"]["id"].toString() == selectedSection;
          }).toList();

          filteredNoteBookIds =
              filteredResults.map<int>((item) => item["id"] as int).toList();

          NoteBooktype = filteredResults
              .map<String>(
                  (item) => (item["unit_name"] ?? "Unknown").toString())
              .toList();
          NoteBookName = filteredResults
              .map<String>(
                  (item) => (item["syllabus"]['name'] ?? "Unknown").toString())
              .toList();
          setState(() {
            isLoading = false;
            isLoadingNoteBookType = false;
            filteredNoteBookIds = filteredNoteBookIds;
            NoteBooktype = NoteBooktype;
            NoteBookName = NoteBookName;
            selectedNoteBooktype = NoteBooktype.first;
          });
        } else {
          print('Error: "results" key is missing or not a list.');
          setState(() {
            isLoading = false;
            isLoadingNoteBookType = false;
            filteredNoteBookIds = [];
            NoteBooktype = [];
            NoteBookName = [];
          });
        }
      } else {
        print('Failed to load data. Status code: ${response.statusCode}');
        setState(() {
          isLoading = false;
          isLoadingNoteBookType = false;
          filteredNoteBookIds = [];
          NoteBooktype = [];
          NoteBookName = [];
        });
      }
    } catch (e) {
      print('Error fetching data: $e');
      setState(() {
        isLoading = false;
        isLoadingNoteBookType = false;
        filteredNoteBookIds = [];
        NoteBooktype = [];
        NoteBookName = [];
      });
    }
  }

  Future<void> fetchNoteBooklessonplanforTeacher() async {
    setState(() {
      isLoadingClasses = true;
      isLoadingNoteBookType = true;
    });

    final String apiUrl =
        "${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/notebook/lesson-plan/";

    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data.containsKey('results') && data['results'] is List) {
          List<dynamic> results = data['results'];
          // Parse "from" date assuming dd-mm-yyyy format.
          List<String> fromParts = datefrom.split('-');
          int fromDay = int.parse(fromParts[0]);
          int fromMonth = int.parse(fromParts[1]);
          int fromYear = int.parse(fromParts[2]);
          DateTime fromDate = DateTime(fromYear, fromMonth, fromDay);

          // Parse "to" date and set time to the end of the day (23:59:59)
          List<String> toParts = dateTo.split('-');
          int toDay = int.parse(toParts[0]);
          int toMonth = int.parse(toParts[1]);
          int toYear = int.parse(toParts[2]);
          DateTime toDate = DateTime(toYear, toMonth, toDay, 23, 59, 59);

          // Filter results based on updated_at date.
          List<dynamic> filteredResults = results.where((result) {
            if (result['updated_at'] == null) return false;
            DateTime updatedAt = DateTime.parse(result['updated_at']);
            return (updatedAt.isAfter(fromDate) ||
                    updatedAt.isAtSameMomentAs(fromDate)) &&
                (updatedAt.isBefore(toDate) ||
                    updatedAt.isAtSameMomentAs(toDate));
          }).toList();

          List<String> teacherNames = [];
          for (var result in filteredResults) {
            var createdBy = result['created_by_detail'];
            if (createdBy != null &&
                createdBy is Map &&
                createdBy.containsKey('name') &&
                createdBy['name'].toString().isNotEmpty) {
              teacherNames.add(createdBy['name']);
            }
          }

          for (var result in filteredResults) {
            var createdBy = result['created_by_detail'];
            if (createdBy != null &&
                createdBy is Map &&
                createdBy.containsKey('name') &&
                createdBy['name'].toString().isNotEmpty) {
              String teacherName = createdBy['name'];
              int notebookId = result['id'];
              if (teacherNotebookMap.containsKey(teacherName)) {
                teacherNotebookMap[teacherName]!.add(notebookId);
              } else {
                teacherNotebookMap[teacherName] = [notebookId];
              }
            }
          }

          setState(() {
            isLoadingClasses = false;
            isLoadingNoteBookType = false;
            notebookdatabyteacher = filteredResults;
            Teacher = teacherNames.toSet().toList();
          });
        } else {
          print('Error: "results" key is missing or not a list.');
          setState(() {
            isLoadingClasses = false;
            isLoadingNoteBookType = false;
            notebookdatabyteacher = [];
            Teacher = [];
          });
        }
      } else {
        print('Failed to load data. Status code: ${response.statusCode}');
        setState(() {
          isLoadingClasses = false;
          isLoadingNoteBookType = false;
          notebookdatabyteacher = [];
          Teacher = [];
        });
      }
    } catch (e) {
      print('Error fetching data: $e');
      setState(() {
        isLoadingClasses = false;
        isLoadingNoteBookType = false;
        notebookdatabyteacher = [];
        Teacher = [];
      });
    }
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
              ],
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          RoundedButton(
            textColor: Colors.white,
            color: const Color.fromRGBO(78, 116, 249, 1),
            text: 'Select NoteBook',
            onPressed: () async {
              await fetchNoteBooklessonplan();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GradewizeNotebookpage(
                    selectedNoteBook: selectedNoteBooktype,
                    filteredNoteBookIds: filteredNoteBookIds,
                    calss_id: selectedClass,
                    section_id: selectedSection,
                  ),
                ),
              );
            },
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
          _buildSelectDates(),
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
              labelTitel: 'Select teacher',
              labelText: TeacherLabel,
              value: Teacher.contains(selectedTeacher) ? selectedTeacher : null,
              items: Teacher.map((teacherName) => DropdownMenuItem<String>(
                    value: teacherName,
                    child: Text(
                      teacherName,
                      style: const TextStyle(
                          fontSize: 18, color: Color.fromARGB(255, 77, 74, 74)),
                    ),
                  )).toList(),
              onChanged: (value) {
                setState(() {
                  selectedTeacher = value!;
                  TeacherLabel = value;
                });
              },
              isLoading: isLoadingClasses,
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          RoundedButton(
            textColor: Colors.white,
            color: const Color.fromRGBO(78, 116, 249, 1),
            text: 'View Submissions',
            onPressed: () async {
              if (teacherNotebookMap.containsKey(selectedTeacher)) {
                List<int>? notebooksForTeacher =
                    teacherNotebookMap[selectedTeacher];

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => teacherwizenotebookpage(
                      NoteBookdata: notebooksForTeacher,
                    ),
                  ),
                );
              }
            },
          ),
          const SizedBox(
            height: 20,
          )
        ],
      ),
    );
  }

  Widget _buildSelectDates() {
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
                  'Select Dates',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.white,
                    height: 2,
                  ),
                ),
              ),
              // "From" Date Selector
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
                              color: Colors.white,
                              height: 2,
                            ),
                          ),
                          Text(
                            datefrom, // Ensure datefrom is defined in your State
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Colors.white,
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
                                    // Check if both dates have been selected
                                    if (datefrom.isNotEmpty &&
                                        dateTo.isNotEmpty) {
                                      fetchNoteBooklessonplanforTeacher();
                                    }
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
              // "To" Date Selector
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
                              color: Colors.white,
                              height: 2,
                            ),
                          ),
                          Text(
                            dateTo, // Ensure dateTo is defined in your State
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Colors.white,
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
                                    // Check if both dates have been selected
                                    if (datefrom.isNotEmpty &&
                                        dateTo.isNotEmpty) {
                                      fetchNoteBooklessonplanforTeacher();
                                    }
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
                  onChanged:items.isNotEmpty ? onChanged : null,
                ),
        ),
      ),
    );
  }
}
