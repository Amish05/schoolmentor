import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:school_mentor/ServerUser.dart';
import 'package:http/http.dart' as http;

class GradewizeNotebookpage extends StatefulWidget {
  final selectedNoteBook;
  final section_id;
  final calss_id;
  final filteredNoteBookIds;
  const GradewizeNotebookpage({
    super.key,
    required this.calss_id,
    required this.filteredNoteBookIds,
    required this.section_id,
    required this.selectedNoteBook,
  });

  @override
  State<GradewizeNotebookpage> createState() => _GradewizeNotebookpageState();
}

class _GradewizeNotebookpageState extends State<GradewizeNotebookpage> {
  late Future<List<dynamic>> futureNoteBookData = Future.value([]);

  bool isLoading = false;
  bool hasFetchedData = false;

  @override
  void initState() {
    super.initState();
    futureNoteBookData = fetchAllNoteBookData();
  }

  Future<List<dynamic>> fetchAllNoteBookData() async {
    setState(() {
      isLoading = true;
    });

    try {
      // Convert the incoming IDs to a Dart List<int>
      List<int> notebookIds = List<int>.from(widget.filteredNoteBookIds);

      // Map IDs to Future<List<dynamic>>
      List<Future<List<dynamic>>> futureResponses =
          notebookIds.toSet().map((id) => fetchNoteBookData(id)).toList();

      // Wait for all futures to complete and flatten the list
      List<List<dynamic>> responses = await Future.wait(futureResponses);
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

  Future<List<dynamic>> fetchNoteBookData(int lessonPlanId) async {
    final String apiUrl =
        "${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/notebook/lesson-plan/$lessonPlanId/topic/";
    print(apiUrl);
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
        print(data);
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
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Note Book Lesson Plans',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: Color.fromARGB(255, 51, 51, 51),
            ),
          ),
        ),
        body: FutureBuilder<List<dynamic>>(
          future: futureNoteBookData,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _showPopup(context);
              });
              return const SizedBox();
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
                        ],
                      ),
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }

  Future _showPopup(BuildContext context) {
    return showDialog(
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
                "To access submission details, you should request your teachers to submit their lesson plans.",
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
}
