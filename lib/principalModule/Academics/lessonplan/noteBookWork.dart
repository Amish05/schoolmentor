// ignore_for_file: prefer_typing_uninitialized_variables, non_constant_identifier_names, file_names

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/Academics/lessonplan/NoteBookDetialPage.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:school_mentor/ServerUser.dart';

class NoteBookWork extends StatefulWidget {
  final selectedNoteBook;
  final NoteBookId;
  final syllabus_id;
  final calss_id;
  final SelectedNoteBookName;
  const NoteBookWork({
    super.key,
    required this.calss_id,
    required this.SelectedNoteBookName,
    required this.syllabus_id,
    required this.NoteBookId,
    required this.selectedNoteBook,
  });
  @override
  State<NoteBookWork> createState() => _NoteBookWorkState();
}

class _NoteBookWorkState extends State<NoteBookWork> {
  late Future<List<dynamic>> futureNoteBookData;
  @override
  void initState() {
    super.initState();
    futureNoteBookData = fetchBookWorkData(widget.NoteBookId);
  }

  Future<List<dynamic>> fetchBookWorkData(int NoteBooklessonPlanId) async {
    final String apiUrl =
        "${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/notebook/lesson-plan/$NoteBooklessonPlanId/topic/";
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
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Note Book Work',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: FutureBuilder<List<dynamic>>(
          future: futureNoteBookData,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return const Center(child: Text('Error loading data'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('No data available'));
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const TutorialButton(),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Q No.',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.black),
                      ),
                      Text(
                        'Topic',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.black),
                      ),
                      Text(
                        'DLPS',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.black),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ...snapshot.data!.asMap().entries.map((entry) {
                    final index = entry.key + 1;
                    final item = entry.value;
                    final dlps = (item['student_learning_objective'] != null &&
                            item['development'] != null)
                        ? '02'
                        : '01';
                    return _buildListOFWork(
                      qno: index.toString(),
                      titel: item['topic'] ?? 'Unknown',
                      dlps: dlps,
                      onChanged: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NoteBookDetail(
                              dlp: dlps,
                              Notebooklessonplan: item,
                              SelectedNoteBookName:widget.SelectedNoteBookName,
                              calss_id: widget.calss_id,
                              syllabus_id: widget.syllabus_id,
                            ),
                          ),
                        );
                      },
                    );
                  }).toList(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildListOFWork({
    required String titel,
    required String qno,
    required String dlps,
    required Function() onChanged,
  }) {
    return GestureDetector(
      onTap: onChanged,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(10)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: const Color.fromRGBO(244, 245, 246, 1),
                  borderRadius: BorderRadius.circular(8)),
              child: Center(
                child: Text(
                  qno,
                  style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Colors.black),
                ),
              ),
            ),
            Text(
              titel,
              style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Colors.black),
            ),
            Container(
              padding: const EdgeInsets.all(4),
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: const Color.fromRGBO(149, 134, 251, 1),
                  borderRadius: BorderRadius.circular(8)),
              child: Center(
                child: Text(
                  dlps,
                  style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
