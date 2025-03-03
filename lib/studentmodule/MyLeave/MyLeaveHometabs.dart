// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, file_names, constant_identifier_names, prefer_const_literals_to_create_immutables

import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/studentmodule/calender/calender.dart';
import 'package:school_mentor/roundButton.dart';

enum LeaveType { Casual, Sick, Other }

class MyLeaveHometabs extends StatefulWidget {
  const MyLeaveHometabs({super.key});

  @override
  _MyLeaveHometabsState createState() => _MyLeaveHometabsState();
}

class _MyLeaveHometabsState extends State<MyLeaveHometabs> {
  late String datefrom;
  late String dateTo;
  bool isLoading = true;
  TextEditingController leaveReason = TextEditingController();
  List StudentleaveHistory = [];
  LeaveType? _selectedLeaveType = LeaveType.Sick;
  final List<String> MyLeaves_tab = [
    'Apply',
    'History',
  ];
  int selectedIndex = 0;
  @override
  void initState() {
    super.initState();
    datefrom = '';
    dateTo = '';
  }
int calculateDaysBetween(String startDate, String endDate) {
    DateTime start = DateTime.parse(startDate);
    DateTime end = DateTime.parse(endDate);
    return end.difference(start).inDays + 1; // Include last day
  }
  Future<void> PostLeave() async {
    final Uri apiUrl = Uri.parse(
        '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/my/leave/');
    final response = await http.post(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
        'Content-Type': 'application/json',
      },
      body: json.encode({
        "start_date": datefrom,
        "end_date": dateTo,
        "reason": leaveReason.text,
        "leave_type": _selectedLeaveType!.name
      }),
    );

    if (response.statusCode == 201) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Leave Applyed successfully'),
          duration: Duration(seconds: 2),
        ),
      );
    } else {
      print('Response body: ${response.body}');
    }
  }

  Future<void> GetLeave() async {
    setState(() {
      isLoading = true; 
    });

    try {
      final Uri apiUrl = Uri.parse(
          '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/my/leave/');
      final response = await http.get(
        apiUrl,
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data.containsKey('results')) {
          StudentleaveHistory = data['results'];
        } else {
          StudentleaveHistory = [];
        }
      } else {
        print('Response body: ${response.body}');
        StudentleaveHistory = [];
      }
    } catch (e) {
      print("Error fetching leave data: $e");
      StudentleaveHistory = [];
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      padding: const EdgeInsets.only(top: 8),
      width: screenWidth * 0.9,
      height: screenHeight * 0.72,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: MyLeaves_tab.asMap().entries.map((entry) {
              int index = entry.key;
              String syllabusValue = entry.value;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                    if (selectedIndex == 1) {
                      GetLeave();
                    }
                  });
                },
                child: Column(
                  children: [
                    Text(
                      syllabusValue,
                      style: TextStyle(
                          color: selectedIndex == index
                              ? Colors.blue
                              : const Color.fromARGB(255, 117, 129, 143),
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      height: 2,
                      width: screenWidth * 0.45,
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
            child: IndexedStack(index: selectedIndex, children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    _buildSelectLeaveDates(),
                    _buildLeaveType(),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: MediaQuery.of(context).size.height * 0.15,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: const Color.fromRGBO(255, 255, 255, 1),
                        ),
                        child: TextField(
                          controller: leaveReason,
                          decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                  color: Color.fromRGBO(203, 211, 221, 1)),
                              hintText: 'Enter leave reason'),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    RoundedButton(
                        textColor: Colors.white,
                        color: const Color.fromRGBO(78, 116, 249, 1),
                        text: 'Submit',
                        onPressed: () {
                          if (datefrom.isEmpty ||
                              dateTo.isEmpty ||
                              leaveReason.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    'Please fill in all fields before submitting'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          } else {
                            PostLeave();
                          }
                        }),
                  ],
                ),
              ),
              Column(
                children: [
                  Expanded(
                    child: isLoading
                        ? const Center(
                            child: CircularProgressIndicator()) 
                        : StudentleaveHistory.isEmpty
                            ? const Center(
                                child: Text("No leave records found"))
                            : ListView.builder(
                                itemCount: StudentleaveHistory.length,
                                itemBuilder: (context, index) {
                                  var leave = StudentleaveHistory[index];
                                  return _buildLeavehistory(
                                     leave['applicant_detail']['name'] ??
                                              'Unknown',
                                          leave['leave_type'] ?? 'N/A',
                                          leave['status'] ?? 'Pending',
                                          leave['start_date'] ?? 'N/A',
                                          leave['end_date'] ?? 'N/A',
                                          calculateDaysBetween(
                                                  leave['start_date'],
                                                  leave['end_date'])
                                              .toString(),
                                          leave['reason'] ??
                                              'No reason provided',
                                          leave['applicant_detail']['image'] ??
                                              '',
                                          leave['status']
                                  );
                                },
                              ),
                  ),
                ],
              ),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaveType() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color.fromRGBO(255, 255, 255, 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Leave Type',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Color.fromRGBO(1, 4, 13, 1),
              height: 2,
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildLeaveTypeButton(LeaveType.Casual),
              _buildLeaveTypeButton(LeaveType.Sick),
              _buildLeaveTypeButton(LeaveType.Other),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLeaveTypeButton(LeaveType leaveType) {
    final isSelected = _selectedLeaveType == leaveType;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedLeaveType = leaveType;
        });
      },
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: isSelected
                  ? const Color.fromRGBO(236, 176, 205, 1)
                  : const Color.fromRGBO(244, 245, 246, 1),
              border: Border.all(
                color: isSelected
                    ? const Color.fromRGBO(236, 176, 205, 1)
                    : const Color.fromRGBO(244, 245, 246, 1),
              ),
            ),
            child: Icon(
              Icons.check,
              size: 16,
              color: isSelected
                  ? const Color.fromRGBO(255, 255, 255, 1)
                  : const Color.fromRGBO(244, 245, 246, 1),
            ),
          ),
          Text(
            leaveType.toString().split('.').last,
            style: const TextStyle(
              color: Color.fromRGBO(1, 4, 13, 1),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeavehistory(
      String name,
      String leave_type,
      String Status,
      String dateFrom,
      String dateTo,
      String leaveDays,
      String Reason,
      String image,
      String status) {
    return Container(
      padding: const EdgeInsets.only(top: 15, left: 10, right: 10, bottom: 15),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color.fromRGBO(147, 147, 147, 0.04)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                          image: NetworkImage(image),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Colors.black87,
                          height: 2,
                        ),
                      ),
                      Text(
                        leave_type,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: Colors.black87,
                          height: 2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: null,
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all<Color>(
                    const Color.fromARGB(255, 239, 251, 250),
                  ),
                ),
                child: Text(
                  Status,
                  style: const TextStyle(
                    color: Color.fromARGB(255, 93, 216, 208),
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              )
            ],
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'Leave Info',
              style: TextStyle(
                color: Color.fromARGB(255, 0, 0, 0),
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.only(top: 15, bottom: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              // color: const Color.fromRGBO(149, 134, 251, 1),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.fromRGBO(135, 148, 251, 1),
                  Color.fromRGBO(169, 138, 231, 1),
                ],
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'From',
                      style: TextStyle(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Image.asset('images/leaveCalender.png'),
                        const SizedBox(
                          width: 5,
                        ),
                        Text(
                          datefrom,
                          style: const TextStyle(
                            color: Color.fromARGB(255, 255, 255, 255),
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      'Remarks: $status',
                      style: const TextStyle(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'To',
                      style: TextStyle(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        Image.asset('images/leaveCalender.png'),
                        const SizedBox(
                          width: 5,
                        ),
                        Text(
                          dateTo,
                          style: const TextStyle(
                            color: Color.fromARGB(255, 255, 255, 255),
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      'Leaves $leaveDays days',
                      style: const TextStyle(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'Reason',
              style: TextStyle(
                color: Color.fromARGB(255, 1, 1, 1),
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color.fromRGBO(244, 245, 246, 1),
            ),
            child: Text(
              Reason,
              style: const TextStyle(
                color: Color.fromRGBO(111, 111, 121, 1),
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSelectLeaveDates() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Container(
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
                                        dateTo = '$year-$month-$day';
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
        ),
      ],
    );
  }
}
