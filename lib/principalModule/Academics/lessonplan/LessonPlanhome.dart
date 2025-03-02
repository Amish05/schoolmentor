// ignore_for_file: camel_case_types, file_names, prefer_typing_uninitialized_variables, non_constant_identifier_names

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/principalModule/Academics/lessonplan/LessonPlanPagetabs.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/ServerUser.dart';

class LessonPlanHome extends StatefulWidget {
  final syllabus_id;
  final calss_id;
  final section_id;
  const LessonPlanHome({
    super.key,
    required this.section_id,
    required this.calss_id,
    required this.syllabus_id,
  });

  @override
  State<LessonPlanHome> createState() => _LessonPlanHomeState();
}

class _LessonPlanHomeState extends State<LessonPlanHome> {
  bool isLoading = false;
  List<dynamic> filteredbookworkIds = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await fetchAndNavigate(); // Wait for this to complete
    });
  }

  Future<void> fetchAndNavigate() async {
    setState(() {
      isLoading = true;
    });

    final String apiUrl =
        "${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/bookwork/lesson-plan/";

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
          filteredbookworkIds = data['results']
              .where((item) =>
                  item["section"]["id"].toString() == widget.section_id &&
                  item['syllabus']['id'].toString() == widget.syllabus_id)
              .map((item) => item["id"]) // Convert int to String
              .toList();

          setState(() {
            filteredbookworkIds = filteredbookworkIds;
          });
        } else {
          print('Error: "results" key is missing or not a list.');
          setState(() {
            filteredbookworkIds = [];
          });
        }
      } else {
        print('Failed to load data. Status code: ${response.statusCode}');
        setState(() {
          filteredbookworkIds = [];
        });
      }
    } catch (e) {
      print('Error fetching data: $e');
      setState(() {
        filteredbookworkIds = [];
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Lesson Plans',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: Color.fromARGB(255, 51, 51, 51),
            ),
          ),
        ),
        body: Stack(
          children: [
            // Main content
            SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const TutorialButton(),
                  const SizedBox(height: 10),
                  if (isLoading == false)
                    LessonPlanHomePagetabs( 
                      filteredbookworkIds: filteredbookworkIds,
                      calss_id: widget.calss_id,
                      syllabus_id: widget.syllabus_id,
                      section_id: widget.section_id,
                    ),
                ],
              ),
            ),
            // Loading Indicator
            if (isLoading)
              Container(
                color: Colors.black.withOpacity(0.3),
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
