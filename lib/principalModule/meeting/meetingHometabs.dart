// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, file_names, constant_identifier_names, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/principalModule/meeting/meetingDataList.dart';

class MeetingHometabs extends StatefulWidget {
  const MeetingHometabs({super.key});

  @override
  _MeetingHometabsState createState() => _MeetingHometabsState();
}

class _MeetingHometabsState extends State<MeetingHometabs> {
  late String StartTimeOfMeeting;
  late String EndTimeOfMeeting;
  final PageController _pageController = PageController();

  final List<String> Meetings_tab = [
    'Incomplete',
    'Complete',
  ];
  int selectedIndex = 0;

  final List<MeetingData> completemeetings = [
    MeetingData(
      name: 'Noman Afzal',
      dateOfMeeting: '2024-04-25',
      startTimeOfMeeting: '08:00',
      endTimeOfMeeting: '08:30',
      reason:
          'Discuss current progress, address challenges, and align on next steps for the final year project.',
    ),
    MeetingData(
      name: 'Noman Afzal',
      dateOfMeeting: '2024-04-25',
      startTimeOfMeeting: '08:00',
      endTimeOfMeeting: '08:30',
      reason:
          'Discuss current progress, address challenges, and align on next steps for the final year project.',
    ),
    MeetingData(
      name: 'Noman Afzal',
      dateOfMeeting: '2024-04-25',
      startTimeOfMeeting: '08:00',
      endTimeOfMeeting: '08:30',
      reason:
          'Discuss current progress, address challenges, and align on next steps for the final year project.',
    ),
  ];
  final List<MeetingData> Incompletemeetings = [
    MeetingData(
      name: 'Noman Afzal',
      dateOfMeeting: '2024-04-25',
      startTimeOfMeeting: '08:00',
      endTimeOfMeeting: '08:30',
      reason:
          'Discuss current progress, address challenges, and align on next steps for the final year project.',
    ),
    MeetingData(
      name: 'Noman Afzal',
      dateOfMeeting: '2024-04-25',
      startTimeOfMeeting: '08:00',
      endTimeOfMeeting: '08:30',
      reason:
          'Discuss current progress, address challenges, and align on next steps for the final year project.',
    ),
    MeetingData(
      name: 'Noman Afzal',
      dateOfMeeting: '2024-04-25',
      startTimeOfMeeting: '08:00',
      endTimeOfMeeting: '08:30',
      reason:
          'Discuss current progress, address challenges, and align on next steps for the final year project.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    DateFormat('MMMM').format(now);
    StartTimeOfMeeting = DateFormat('dd-MM-yyyy').format(now);
    EndTimeOfMeeting = DateFormat('dd-MM-yyyy').format(now);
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
            children: Meetings_tab.asMap().entries.map((entry) {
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
                  SingleChildScrollView(
                    child: Column(
                      children: completemeetings.map((meeting) {
                        return _buildMeetinghistory(
                          meeting.name,
                          meeting.dateOfMeeting,
                          meeting.startTimeOfMeeting,
                          meeting.endTimeOfMeeting,
                          meeting.reason,
                        );
                      }).toList(),
                    ),
                  ),
                  SingleChildScrollView(
                    child: Column(
                      children: Incompletemeetings.map((meeting) {
                        return _buildMeetinghistory(
                          meeting.name,
                          meeting.dateOfMeeting,
                          meeting.startTimeOfMeeting,
                          meeting.endTimeOfMeeting,
                          meeting.reason,
                        );
                      }).toList(),
                    ),
                  ),
                ]),
          ),
        ],
      ),
    );
  }

  Widget _buildMeetinghistory(String name, String DateOfMeeting,
      String StartTimeOfMeeting, String EndTimeOfMeeting, String Reason) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(left: 10, right: 10, top: 10),
          padding: const EdgeInsets.only(
            left: 10,
            right: 10,
          ),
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
              const Text(
                'Generated By',
                style: TextStyle(
                  color: Color.fromARGB(255, 93, 216, 208),
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: const DecorationImage(
                        image: AssetImage('images/girllaptop.png'),
                        fit: BoxFit.contain,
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
                          color: Color.fromRGBO(93, 216, 208, 1),
                          height: 2,
                        ),
                      ),
                      Text(
                        DateOfMeeting,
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
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.only(left: 10, right: 10),
          margin: const EdgeInsets.only(left: 10, right: 10),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16.0),
                bottomRight: Radius.circular(16.0),
              ),
              color: Color.fromRGBO(147, 147, 147, 0.04)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 10,
              ),
              Container(
                padding: const EdgeInsets.only(top: 15, bottom: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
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
                          'Start Time',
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
                              StartTimeOfMeeting,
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Duration',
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
                              EndTimeOfMeeting,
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
                  ],
                ),
              ),
              const SizedBox(
                height: 8,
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
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: RoundedButton(
                    textColor: Colors.white,
                    color: const Color.fromRGBO(78, 116, 249, 1),
                    text: 'Acknowledge',
                    onPressed: () {}),
              )
            ],
          ),
        ),
      ],
    );
  }
}
