// ignore_for_file: prefer_typing_uninitialized_variables, non_constant_identifier_names, file_names

import 'package:flutter/material.dart';
import 'package:school_mentor/ServerUser.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:school_mentor/teacherModule/Academics/Academics.dart';

class NoteBookreview extends StatefulWidget {
  final String Notebooklessonid;
  final String Questiontype;
  final String syllabus_id;
  final String calss_id;
  final String SelectedNoteBookName;
  final String noteBookTopic;

  const NoteBookreview({
    super.key,
    required this.noteBookTopic,
    required this.SelectedNoteBookName,
    required this.calss_id,
    required this.syllabus_id,
    required this.Notebooklessonid,
    required this.Questiontype,
  });

  @override
  State<NoteBookreview> createState() => _NoteBookreviewState();
}

class _NoteBookreviewState extends State<NoteBookreview> {
  late Future<List<dynamic>> futureNoteBookQuestionData;

  @override
  void initState() {
    super.initState();
    futureNoteBookQuestionData = fetchNoteBookQuestionData();
  }

  Future<List<dynamic>> fetchNoteBookQuestionData() async {
    final String apiUrl =
        "${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/notebook/lesson-plan/topic/${widget.Notebooklessonid}/${widget.Questiontype.toLowerCase()}/";

    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data;
      } else {
        throw Exception(
            'Failed to load data (Status code: ${response.statusCode})');
      }
    } catch (e) {
      print('Error fetching data: $e');
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Note Book Work',
          style: TextStyle(
            color: Colors.black,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: FutureBuilder<List<dynamic>>(
        future: futureNoteBookQuestionData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No questions available'));
          } else {
            List<dynamic> questions = snapshot.data!;
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(questions.length),
                  const SizedBox(height: 16.0),
                  const Text(
                    'Review the following questions',
                    style: TextStyle(
                      color: Color.fromRGBO(12, 9, 42, 1),
                      fontSize: 18,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(239, 238, 252, 1),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: _buildAnswerWidgets(questions),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pop(context);
                            Navigator.pop(context);
                            Navigator.pop(context);

                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Academics()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: const BorderSide(
                                color: Color.fromRGBO(106, 90, 224, 0.2),
                                width: 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Go Home',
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
                            Navigator.pop(context);
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color.fromRGBO(78, 116, 249, 1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Again',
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
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildHeader(int questionCount) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      height: 244,
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage('images/quizreviewpage.png'),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5.0),
                      Text(
                        widget.SelectedNoteBookName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 8.0),
                      Text(
                        '${widget.SelectedNoteBookName} ${widget.noteBookTopic} Note Book',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 48,
                  width: 48,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromRGBO(255, 255, 255, 0.406),
                  ),
                  child: const Image(
                    image: AssetImage('images/puzzle.png'),
                    fit: BoxFit.contain,
                  ),
                )
              ],
            ),
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 25.0, bottom: 10),
                child: SizedBox(
                  width: 100.0,
                  height: 100.0,
                  child: Stack(
                    alignment: Alignment.center,
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: questionCount.toDouble(),
                        strokeWidth: 11.0,
                        backgroundColor:
                            const Color.fromARGB(129, 255, 255, 255),
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                      Center(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: questionCount.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 28.0,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              TextSpan(
                                text: '/$questionCount',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.0,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 20.0),
              Expanded(
                child: Text(
                  "Answers $questionCount out of $questionCount questions",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildAnswerWidgets(List<dynamic> questions) {
    return List.generate(questions.length, (index) {
      final questionData = questions[index];
      return _buildAnswerText(
          index + 1, questionData['question'], questionData['answer']);
    });
  }

  Widget _buildAnswerText(int quetionNumber, String question, String answer) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: 5),
            width: 32.0,
            height: 32.0,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '$quetionNumber',
                style: const TextStyle(
                  color: Color.fromRGBO(06, 90, 224, 1),
                  fontSize: 16,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  question,
                  style: const TextStyle(
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  answer,
                  style: const TextStyle(
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      color: Color.fromRGBO(133, 132, 148, 1)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
