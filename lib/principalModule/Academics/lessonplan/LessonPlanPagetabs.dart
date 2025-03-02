// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, file_names, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/Academics/lessonplan/noteBookWork.dart';
import 'package:school_mentor/roundButton.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:school_mentor/ServerUser.dart';
// import 'package:school_mentor/welcom/welcom.dart';

class LessonPlanHomePagetabs extends StatefulWidget {
  final List<dynamic> filteredbookworkIds;
  final syllabus_id;
  final calss_id;
  final section_id;

  LessonPlanHomePagetabs({
    super.key,
    required this.filteredbookworkIds,
    required this.calss_id,
    required this.section_id,
    required this.syllabus_id,
  });

  @override
  _LessonPlanHomePagetabsState createState() => _LessonPlanHomePagetabsState();
}

class _LessonPlanHomePagetabsState extends State<LessonPlanHomePagetabs> {
  late String NoteBooktypeLabel;
  bool isLoadingNoteBookType = true;
  List<String> NoteBooktype = [];
  List<String> NoteBookName = [];
  String? selectedNoteBooktype;
  PageController _pageController = PageController();

  final List<String> LessonPlanHome_tab = [
    'Book Work',
    'Note Book Work',
  ];
  late List<dynamic> filteredNoteBookIds = [];
  int selectedIndex = 0;
  late Future<List<dynamic>> futureBookWorkData = Future.value([]);
  late Future<List<dynamic>> futureNoteBookData = Future.value([]);

  bool isLoading = false;
  bool hasFetchedData = false;

  @override
  void initState() {
    super.initState();
    NoteBooktypeLabel = '';

    NoteBooktype = [
      'Select NoteBook Type',
    ];
    selectedNoteBooktype = NoteBooktype.first;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!hasFetchedData && widget.filteredbookworkIds.isNotEmpty) {
      setState(() {
        futureBookWorkData = fetchAllBookWorkData();
        hasFetchedData = true;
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
            return item["section"]["id"].toString() == widget.section_id &&
                item["syllabus"]["id"].toString() == widget.syllabus_id;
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

  Future<List<dynamic>> fetchAllBookWorkData() async {
    setState(() {
      isLoading = true;
      futureBookWorkData = Future.value([]);
    });

    try {
      List<List<dynamic>> responses = await Future.wait(
        widget.filteredbookworkIds.toSet().map((id) => fetchBookWorkData(id)),
      );

      List<dynamic> allData = responses.expand((data) => data).toList();

      setState(() {
        isLoading = false;
      });

      return allData;
    } catch (e) {
      print('Error fetching book work data: $e');
      setState(() {
        isLoading = false;
      });
      return [];
    }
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
                if (index == 1) {
                  fetchNoteBooklessonplan();
                }
              },
              children: [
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
                      selectedNoteBooktype!,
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
                      'Select NoteBook',
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.white),
                    ),
                  ),
                  _buildDropdownField(
                    labelTitel: 'NoteBook',
                    labelText: 'NoteBook',
                    value: selectedNoteBooktype,
                    items: NoteBooktype,
                    onChanged: (value) => setState(() {
                      selectedNoteBooktype = value!;
                      NoteBooktypeLabel = value;
                    }),
                  ),
                  const SizedBox(height: 8.0),
                ],
              ),
            ),
            const SizedBox(height: 8.0),
            RoundedButton(
              textColor: Colors.white,
              color: (selectedNoteBooktype == "No NoteBook to display" ||
                      NoteBooktype.contains("No NoteBook to display"))
                  ? Colors.grey
                  : const Color.fromRGBO(78, 116, 249, 1),
              text: 'Select NoteBook',
              onPressed: (selectedNoteBooktype == "No NoteBook to display" ||
                      NoteBooktype.contains("No NoteBook to display"))
                  ? null
                  : () async {
                      if (selectedNoteBooktype != null) {
                        int selectedIndex =
                            NoteBooktype.indexOf(selectedNoteBooktype!);

                        // Ensure the index is valid
                        if (selectedIndex != -1 &&
                            filteredNoteBookIds.isNotEmpty) {
                          dynamic selectedNoteBookData =
                              filteredNoteBookIds[selectedIndex];
                          dynamic SelectedNoteBookName =
                              NoteBookName[selectedIndex];
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NoteBookWork(
                                selectedNoteBook: selectedNoteBooktype,
                                NoteBookId: selectedNoteBookData,
                                SelectedNoteBookName:SelectedNoteBookName,
                                calss_id: widget.calss_id,
                                syllabus_id: widget.syllabus_id,
                              ),
                            ),
                          );
                        }
                      }
                    },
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
          child: isLoadingNoteBookType
              ? const CircularProgressIndicator()
              : DropdownButtonFormField<String>(
                  value: value,
                  isExpanded: true,
                  dropdownColor: const Color.fromARGB(150, 255, 255, 255),
                  decoration: const InputDecoration.collapsed(hintText: ''),
                  icon: const Icon(Icons.keyboard_arrow_down_rounded,
                      color: Colors.white),
                  hint: Text(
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
                  onChanged:items.isNotEmpty ? onChanged : null,
                ),
        ),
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
}
