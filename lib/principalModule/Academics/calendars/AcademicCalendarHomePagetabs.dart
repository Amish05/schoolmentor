// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, file_names

import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:school_mentor/ServerUser.dart';

class AcademicCalendarHomePagetabs extends StatefulWidget {
  const AcademicCalendarHomePagetabs({super.key});

  @override
  _AcademicCalendarHomePagetabsState createState() =>
      _AcademicCalendarHomePagetabsState();
}

class _AcademicCalendarHomePagetabsState
    extends State<AcademicCalendarHomePagetabs> {
  PageController _pageController = PageController();

  List<String> AcademicCalendarHome_tab = [
    "Zone - 1 Calendar",
    "Zone - 2 Calendar"
  ];
  late List<dynamic> sessionData = [];
  late List<dynamic> vacationData = [];

  @override
  void initState() {
    super.initState();
    fetchsessionData();
    fetchvacationData();
  }

  Future fetchvacationData() async {
    final String apiUrl =
        "${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/session/vacation/";
    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        setState(() {
          vacationData = data['results'];
        });
      } else {
        throw Exception(
            'Failed to load data with status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching data: $e');
      return [];
    }
  }

  Future fetchsessionData() async {
    final String apiUrl =
        "${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/school/session/";
    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        setState(() {
          sessionData = [data];
        });
      } else {
        throw Exception(
            'Failed to load data with status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching data: $e');
      return [];
    }
  }

  int selectedIndex = 0;
  void _showPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: MediaQuery.of(context).size.width * 0.3,
                height: 41.5,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('images/logowithtitel.png'),
                      fit: BoxFit.fitWidth),
                ),
              ),
              const SizedBox(height: 10.0),
              const Text(
                "Notebook",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8.0),
              const Text(
                "In order to see calendar details, you should generate your own calendar within the Academics module of the School Mentor ERP system.",
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      "No",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      "Yes",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: SizedBox(
        width: screenWidth * 0.9,
        height: screenHeight * 0.72,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: AcademicCalendarHome_tab.asMap().entries.map((entry) {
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
                  _buildzone(),
                  _buildzone(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildzone() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListView.builder(
          itemCount: sessionData.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final session = sessionData[index];
            return Column(
              children: [
                const SizedBox(
                  height: 12,
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(158, 158, 158, 0.4),
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Session Start: ${session['start_at']}',
                        style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14),
                      ),
                      Text(
                        'Session End: ${session['end_at']}',
                        style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(158, 158, 158, 0.4),
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    '${session['session_summary']['working_days']} Total Weeks in a Calendar year',
                    style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 14),
                  ),
                ),
              ],
            );
          },
        ),
        ListView.builder(
          shrinkWrap: true,
          itemCount: vacationData.length,
          itemBuilder: (context, index) {
            final vacation = vacationData[index];
            return Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 8),
              decoration: const BoxDecoration(
                color: Color.fromRGBO(158, 158, 158, 0.4),
              ),
              padding: const EdgeInsets.all(8),
              child: Text(
                '${vacation['name']} Vacations From ${vacation['start_at']} To ${vacation['end_at']}',
                style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14),
              ),
            );
          },
        ),
        const Spacer(),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  _showPopup(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(
                      color: Color.fromRGBO(106, 90, 224, 0.2), width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  '1st T Details',
                  style: TextStyle(
                    color: Color.fromRGBO(78, 116, 249, 1),
                    fontSize: 16,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8.0),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  _showPopup(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromRGBO(78, 116, 249, 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  '2nd T Details',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
