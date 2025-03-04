// ignore_for_file: non_constant_identifier_names, library_private_types_in_public_api, avoid_print

import 'dart:convert';
import 'package:school_mentor/ServerUser.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/principalModule/attendance/AttendanceOption.dart';
import 'package:school_mentor/principalModule/attendance/StudentAttendancedata.dart';
import 'package:school_mentor/principalModule/calender/calender.dart';
import 'package:school_mentor/roundButton.dart';

class attendanceTab extends StatefulWidget {
  attendanceTab({
    super.key,
  });

  @override
  _attendanceTabState createState() => _attendanceTabState();
}

class _attendanceTabState extends State<attendanceTab> {
  bool isHoliday = false;
  bool loadDataPressed = false;
  bool isLoadingClasses = false;
  bool isLoadingSections = false;
  bool isLoadingAttendance = false;
  late String selectedClass;
  late String selectedSection;
  late String ClassLabel;
  late String SectionLabel;
  late List<Map<String, String>> classes;
  late List<Map<String, String>> sections;
  late String datefrom;
  var students;

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();
    DateFormat('MMMM').format(now);
    datefrom = DateFormat('yyyy-MM-dd').format(now);
    selectedClass = '';
    selectedSection = '';
    ClassLabel = 'Select Class';
    SectionLabel = 'Select Section';
    classes = [];
    sections = [];
    students = [];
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

  Future<void> fetchAttendanceData() async {
    setState(() {
      isLoadingAttendance = true;
    });

    final Uri apiUrl = Uri.parse(
        '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/student/attendance/list/$selectedSection/$datefrom/');
    final response = await http.get(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        students = (data['results'] as List).map((student) {
          String status = student['attendance_detail']['status'];
          int attendanceId = student['attendance_detail']['id'] ?? 0;
          return StudentAttendanceData(
            name: '${student['first_name']} ${student['last_name']}',
            sOrO: student['father_name'],
            attendance_id: attendanceId,
            student_id: student['id'].toString(),
            isPresent: status == 'Present',
            isAbsent: status == 'Absent',
            isOnLeave: status == 'Leave',
          );
        }).toList();

        isLoadingAttendance = false;
      });
    } else {
      setState(() {
        isLoadingAttendance = false;
      });
      print('Failed to load data: ${response.statusCode}');
    }
  }

  Future<void> updateAttendanceAsHoliday(
      String SectionId, String status) async {
    final Uri apiUrl = Uri.parse(
        '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/student/attendance/mark/all/$SectionId/');
    final response = await http.post(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'plateform': "App",
        'status': status,
        'date': datefrom,
      }),
    );

    if (response.statusCode == 200) {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Holiday Applyed successfully'),
          duration: Duration(seconds: 2),
        ),
      );
     
    } else {
      print('Failed to mark attendance: ${response.statusCode}');
      print('Response body: ${response.body}');
    }
  }

  Future<void> updateAttendanceStatus(
      String studentId, String attendance_id, String status) async {
    final Uri apiUrl = Uri.parse(
        '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/student/$studentId/attendance/update/$attendance_id/');
    final response = await http.put(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'status': status,
      }),
    );

    if (response.statusCode == 200) {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Attendance Update successfully'),
          duration: Duration(seconds: 2),
        ),
      );
    } else {
      print('Failed to mark attendance: ${response.statusCode}');
      print('Response body: ${response.body}');
    }
  }

  Future<void> MarkAttendanceStatus(String studentId, String status) async {
    final Uri apiUrl = Uri.parse(
        '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/student/$studentId/attendance/mark/');
    final response = await http.post(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
        'Content-Type': 'application/json',
      },
      body:
          json.encode({'status': status, "date": datefrom, "plateform": "App"}),
    );

    if (response.statusCode == 200) {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Attendance Mark successfully'),
          duration: Duration(seconds: 2),
        ),
      );
    } else {
      print('Failed to mark attendance: ${response.statusCode}');
      print('Response body: ${response.body}');
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return SizedBox(
      width: screenWidth * 0.9,
      child: Column(
        children: [
          _buildUploadContent(),
          const SizedBox(
            height: 10,
          ),
          if (loadDataPressed)
            _buildAttendanceContent(), // Show attendance content if load data button is pressed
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
                  text: 'Load Data',
                  onPressed: () {
                    setState(() {
                      students = [];

                      loadDataPressed = true;
                    });
                    if (loadDataPressed) {
                      fetchAttendanceData();
                    }
                  },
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
    required Function(String?)? onChanged,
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
                  value: items.isNotEmpty
                      ? value
                      : null, // Ensure value is null when items are empty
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
                    items.isNotEmpty ? labelText : 'No options available',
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

  Widget buildStudentCard(StudentAttendanceData student) {
    return Card(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10.0),
            decoration: const BoxDecoration(
              color: Color.fromRGBO(93, 216, 208, 0.14),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Name: ',
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          color: Color.fromRGBO(93, 216, 208, 1),
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
                    ),
                    Text(
                      student.name,
                      style: const TextStyle(
                          fontFamily: 'Poppins',
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'S/O:',
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          color: Color.fromRGBO(93, 216, 208, 1),
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
                    ),
                    Text(
                      student.sOrO,
                      style: const TextStyle(
                          fontFamily: 'Poppins',
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AttendanceOption(
                  checkColor: const Color.fromRGBO(93, 216, 208, 1),
                  label: 'Present',
                  value: student.isPresent,
                  onChanged: (bool? value) {
                    setState(() {
                      student.isPresent = value!;
                      if (value) {
                        student.isAbsent = false;
                        student.isOnLeave = false;

                        if (student.attendance_id == 0) {
                          MarkAttendanceStatus(student.student_id, 'Present');
                        } else {
                          updateAttendanceStatus(student.student_id,
                              student.attendance_id.toString(), 'Present');
                        }
                      } else {
                        if (student.attendance_id == 0) {
                          MarkAttendanceStatus(student.student_id, 'Unmark');
                        } else {
                          updateAttendanceStatus(student.student_id,
                              student.attendance_id.toString(), 'Unmark');
                        }
                      }
                    });
                  },
                ),
                AttendanceOption(
                  checkColor: const Color.fromRGBO(255, 89, 89, 1),
                  label: 'Absent',
                  value: student.isAbsent,
                  onChanged: (bool? value) {
                    setState(() {
                      student.isAbsent = value!;
                      if (value) {
                        student.isPresent = false;
                        student.isOnLeave = false;
                        if (student.attendance_id == 0) {
                          MarkAttendanceStatus(student.student_id, 'Absent');
                        } else {
                          updateAttendanceStatus(student.student_id,
                              student.attendance_id.toString(), 'Absent');
                        }
                      } else {
                        if (student.attendance_id == 0) {
                          MarkAttendanceStatus(student.student_id, 'Unmark');
                        } else {
                          updateAttendanceStatus(student.student_id,
                              student.attendance_id.toString(), 'Unmark');
                        }
                      }
                    });
                  },
                ),
                AttendanceOption(
                  checkColor: const Color.fromRGBO(78, 116, 249, 1),
                  label: 'Leave',
                  value: student.isOnLeave,
                  onChanged: (bool? value) {
                    setState(() {
                      student.isOnLeave = value!;
                      if (value) {
                        student.isPresent = false;
                        student.isAbsent = false;
                        if (student.attendance_id == 0) {
                          MarkAttendanceStatus(student.student_id, 'Leave');
                        } else {
                          updateAttendanceStatus(student.student_id,
                              student.attendance_id.toString(), 'Leave');
                        }
                      } else {
                        if (student.attendance_id == 0) {
                          MarkAttendanceStatus(student.student_id, 'Unmark');
                        } else {
                          updateAttendanceStatus(student.student_id,
                              student.attendance_id.toString(), 'Unmark');
                        }
                      }
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: AttendanceOption(
            checkColor: const Color.fromRGBO(78, 116, 249, 1),
            label: 'Marks as Holiday',
            value: isHoliday,
            onChanged: (bool? value) {
              setState(() {
                isHoliday = value!;
                updateAttendanceAsHoliday(selectedSection, 'Unmark');
              });
            },
          ),
        ),
        if (!isHoliday)
          isLoadingAttendance
              ? const Center(
                  child: CircularProgressIndicator(
                    color: const Color.fromARGB(255, 93, 216, 208),
                  ),
                )
              : Container(
                  padding: const EdgeInsets.only(bottom: 10),
                  height: MediaQuery.of(context).size.height * 0.5,
                  child: students.isNotEmpty
                      ? ListView.builder(
                          shrinkWrap: true,
                          itemCount: students.length,
                          itemBuilder: (context, index) {
                            return buildStudentCard(students[index]);
                          },
                        )
                      : const Center(child: Text('No students available')),
                ),
      ],
    );
  }
}
