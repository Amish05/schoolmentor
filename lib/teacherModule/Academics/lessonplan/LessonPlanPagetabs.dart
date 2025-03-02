// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, file_names, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:school_mentor/roundButton.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/teacherModule/Academics/lessonplan/noteBookWork.dart';
// import 'package:school_mentor/welcom/welcom.dart';

class LessonPlanHomePagetabs extends StatefulWidget {
  final List<dynamic> lessonPlanId;
  final syllabus_id;
  final calss_id;
  final section_id;

  LessonPlanHomePagetabs({
    super.key,
    required this.lessonPlanId,
    required this.calss_id,
    required this.section_id,
    required this.syllabus_id,
  });

  @override
  _LessonPlanHomePagetabsState createState() => _LessonPlanHomePagetabsState();
}

class _LessonPlanHomePagetabsState extends State<LessonPlanHomePagetabs> {
  late String selectedQuestiontype;
  late String QuestiontypeLabel;
  late List<String> Questiontype;
  PageController _pageController = PageController();

  final List<String> LessonPlanHome_tab = [
    'Book Work',
    'Note Book Work',
  ];

  int selectedIndex = 0;
  late Future<List<dynamic>> futureBookWorkData;
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    QuestiontypeLabel = '';

    Questiontype = [
      'Select Question Type',
      'MidLiner',
      'MCQS',
      'Fill In The Blanks',
      'Boolen',
      'Match The Colums',
      'Question Answer',
      'Comprehension'
    ];
    selectedQuestiontype = Questiontype.first;
    futureBookWorkData = fetchAllBookWorkData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    setState(() {
      futureBookWorkData =
          fetchAllBookWorkData(); // Reload data when returning to this page
    });
  }

  Future<List<dynamic>> fetchAllBookWorkData() async {
    setState(() {
      isLoading = true;
      futureBookWorkData = Future.value([]);
    });
    List<dynamic> allData = [];

    for (int id in widget.lessonPlanId) {
      try {
        List<List<dynamic>> responses = await Future.wait(
          widget.lessonPlanId.map((id) => fetchBookWorkData(id)),
        );
        allData = responses.expand((data) => data).toList();
      } catch (e) {
        print('Error fetching data for lessonPlanId $id: $e');
      }
    }

    setState(() {
      isLoading = false;
    });

    return allData;
  }

  Future<List<dynamic>> fetchBookWorkData(int lessonPlanId) async {
    final String apiUrl =
        "${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/bookwork/lesson-plan/$lessonPlanId/topic/";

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

        return data ?? [];
      } else {
        throw Exception(
            'Failed to load data with status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching data: $e');
      return [];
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: LessonPlanHome_tab.asMap().entries.map((entry) {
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
                // LessonPlanTabs(),
                _buildBookWorkTab(),
                SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildUploadContent(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookWorkTab() {
    return FutureBuilder<List<dynamic>>(
      future: futureBookWorkData,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('images/clipboard-close.png'),
                const Text('Woops',
                    style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.black)),
                const Text('Book Work Not Found',
                    style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey)),
              ],
            ),
          );
        } else {
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final item = snapshot.data![index];
              return Card(
                margin: const EdgeInsets.all(8.0),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Topic and Duration
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Topic\n${item['topic']}',
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              color: Color.fromARGB(255, 51, 51, 51),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${item['time_duration']} min',
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Colors.black87,
                              height: 2,
                            ),
                          ),
                        ],
                      ),
                      const Divider(), // Separator

                      // Student Objective
                      ListTile(
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Student Objective',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: Color.fromARGB(255, 51, 51, 51),
                              ),
                            ),
                            Text(
                              "${item['student_learning_objective_duration']} min",
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.black87,
                                height: 2,
                              ),
                            ),
                          ],
                        ),
                        subtitle: Text(
                          '${item['student_learning_objective']}',
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Colors.black87,
                            height: 2,
                          ),
                        ),
                      ),

                      // Lesson Introduction
                      ListTile(
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Introduction',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: Color.fromARGB(255, 51, 51, 51),
                              ),
                            ),
                            Text(
                              "${item['lesson_introduction_duration']} min",
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.black87,
                                height: 2,
                              ),
                            ),
                          ],
                        ),
                        subtitle: Text(
                          '${item['lesson_introduction']}',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),

                      // Development
                      ListTile(
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Development',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: Color.fromARGB(255, 51, 51, 51),
                              ),
                            ),
                            Text(
                              "${item['development_duration']} min",
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.black87,
                                height: 2,
                              ),
                            ),
                          ],
                        ),
                        subtitle: Text(
                          '${item['development']}',
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Colors.black87,
                            height: 2,
                          ),
                        ),
                      ),

                      // Recap
                      ListTile(
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Recap',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: Color.fromARGB(255, 51, 51, 51),
                              ),
                            ),
                            Text(
                              "${item['recap_duration']} min",
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.black87,
                                height: 2,
                              ),
                            ),
                          ],
                        ),
                        subtitle: Text(
                          '${item['recap']}',
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Colors.black87,
                            height: 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }
      },
    );
  }

  Widget _buildUploadContent() {
    return SingleChildScrollView(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color.fromRGBO(255, 255, 255, 1),
        ),
        padding: const EdgeInsets.all(8),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      selectedQuestiontype,
                      style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Colors.white),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 8.0),
                    child: Text(
                      'Select Question',
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.white),
                    ),
                  ),
                  _buildDropdownField(
                    labelTitel: 'Question',
                    labelText: 'Question',
                    value: selectedQuestiontype,
                    items: Questiontype,
                    onChanged: (value) => setState(() {
                      selectedQuestiontype = value!;
                      QuestiontypeLabel = value;
                    }),
                  ),
                  const SizedBox(height: 8.0),
                ],
              ),
            ),
            const SizedBox(height: 8.0),
            RoundedButton(
                textColor: Colors.white,
                color: const Color.fromRGBO(78, 116, 249, 1),
                text: 'Select Question',
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NoteBookWork(
                          calss_id: widget.calss_id,
                          lessonPlanId: widget.lessonPlanId,
                          syllabus_id: widget.syllabus_id,
                        ),
                      ));
                }),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String labelTitel,
    required String labelText,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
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
          child: DropdownButtonFormField<String>(
            value: value,
            isExpanded: true,
            dropdownColor: const Color.fromARGB(150, 255, 255, 255),
            decoration: const InputDecoration.collapsed(hintText: ''),
            icon: const Icon(Icons.keyboard_arrow_down_rounded,
                color: Colors.white),
            hint: Text(
              // Set hint to show when nothing is chosen
              labelText,
              style: const TextStyle(
                  fontSize: 18, color: Color.fromARGB(255, 77, 74, 74)),
            ),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(
                      fontFamily: 'Poppins', color: Colors.black),
                ),
              );
            }).toList(),
            onChanged: items.isNotEmpty ? onChanged : null,
          ),
        ),
      ),
    );
  }
}
