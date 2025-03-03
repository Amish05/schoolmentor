// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, file_names, constant_identifier_names, prefer_const_literals_to_create_immutables

import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/principalModule/calender/calender.dart';
import 'package:school_mentor/roundButton.dart';

enum LeaveType { Casual, Sick, Other }

extension LeaveTypeExtension on LeaveType {
  String get name {
    switch (this) {
      case LeaveType.Casual:
        return 'Casual';
      case LeaveType.Sick:
        return 'Sick';
      case LeaveType.Other:
        return 'Other';
      default:
        return '';
    }
  }
}

class MyLeaveHometabs extends StatefulWidget {
  const MyLeaveHometabs({super.key});

  @override
  _MyLeaveHometabsState createState() => _MyLeaveHometabsState();
}

class _MyLeaveHometabsState extends State<MyLeaveHometabs> {
  late String datefrom;
  late String dateTo;
  LeaveType? _selectedLeaveType = LeaveType.Sick;
  List TeacherleaveHistory = [];
  bool isLoading = true;
  int total_leaves = 0;
  int avail_leaves = 0;
  int remaining_leaves = 0;
  TextEditingController leaveReason = TextEditingController();
  final PageController _pageController = PageController();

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
    GetRemainingLeave();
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
          TeacherleaveHistory = data['results'];
        } else {
          TeacherleaveHistory = [];
        }
      } else {
        print('Response body: ${response.body}');
        TeacherleaveHistory = [];
      }
    } catch (e) {
      print("Error fetching leave data: $e");
      TeacherleaveHistory = [];
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> GetRemainingLeave() async {
    setState(() {
      isLoading = true;
    });

    try {
      final Uri apiUrl = Uri.parse(
          '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/my/remaining/leave/');
      final response = await http.get(
        apiUrl,
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        setState(() {
          total_leaves = data['total_leaves'];
          avail_leaves = data['avail_leaves'];
          remaining_leaves = data['remaining_leaves'];
        });
      } else {
        print('Response body: ${response.body}');
        total_leaves = 0;
        avail_leaves = 0;
        remaining_leaves = 0;
      }
    } catch (e) {
      print("Error fetching leave data: $e");
      total_leaves = 0;
      avail_leaves = 0;
      remaining_leaves = 0;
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
            child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                children: [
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
                        LeaveBalanceWidget(),
                        const SizedBox(
                          height: 5,
                        ),
                        RoundedButton(
                          textColor: Colors.white,
                          color: remaining_leaves == 0
                              ? Colors.grey
                              : const Color.fromRGBO(78, 116, 249, 1),
                          text: 'Submit',
                          onPressed: remaining_leaves == 0
                              ? null
                              : () {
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
                                },
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Expanded(
                        child: isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : TeacherleaveHistory.isEmpty
                                ? const Center(
                                    child: Text("No leave records found"))
                                : ListView.builder(
                                    itemCount: TeacherleaveHistory.length,
                                    itemBuilder: (context, index) {
                                      var leave = TeacherleaveHistory[index];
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
                                          leave['status']);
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
      margin: const EdgeInsets.only(left: 12, right: 12),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 245, 245, 245),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Leave Type",
            style: TextStyle(
                color: Color.fromRGBO(143, 143, 143, 1),
                fontSize: 10,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedLeaveType?.name,
              items: LeaveType.values
                  .map<DropdownMenuItem<String>>((LeaveType type) {
                return DropdownMenuItem<String>(
                  value: type.name,
                  child: Text(
                    type.name,
                    style: const TextStyle(
                        color: Color.fromRGBO(29, 29, 29, 1),
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400),
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedLeaveType = LeaveType.values
                      .firstWhere((type) => type.name == newValue);
                });
              },
              icon: const Icon(Icons.keyboard_arrow_down_rounded,
                  color: Colors.black),
              isExpanded: true,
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
      String datestart,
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
                          datestart,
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
                                    events: [],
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
                                    events: [],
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

  Widget LeaveBalanceWidget() {
    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 12.0, top: 5, bottom: 5),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 245, 245, 245),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey),
            ),
            child: Column(
              children: [
                _buildLeaveRow("Total Leaves", total_leaves.toString()),
                _buildLeaveRow("Remaining", remaining_leaves.toString()),
                _buildLeaveRow("Avail", avail_leaves.toString()),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (remaining_leaves == 0)
            const Row(
              children: [
                Icon(Icons.error_outline, color: Colors.red),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "You cannot Submit a leave request because your remaining leave balance has been depleted.",
                    style: TextStyle(
                      color: Colors.red,
                      fontFamily: 'Poppins',
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildLeaveRow(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
