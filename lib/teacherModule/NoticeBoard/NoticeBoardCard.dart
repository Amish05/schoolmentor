// ignore_for_file: non_constant_identifier_names, prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:school_mentor/ServerUser.dart';

class NoticeBoardCard extends StatefulWidget {
  

  const NoticeBoardCard({
    Key? key,
  }) : super(key: key);

  @override
  State<NoticeBoardCard> createState() => _NoticeBoardCardState();
}

class _NoticeBoardCardState extends State<NoticeBoardCard> {
  List<Map<String, String?>> noticeBoardList = [];
  bool isLoading = true; // State to manage loading

  @override
  void initState() {
    super.initState();
    fetchNoticeBoardData(); // Fetch data from the API on initialization
  }

  // Function to fetch data from the API
  Future<void> fetchNoticeBoardData() async {
    try {
      final url =
          '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/activity-calendar/';

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);

        // Parse and add each item to the noticeBoardList
        setState(() {
          for (var item in data) {
            noticeBoardList.add({
              'Date': item['start_at']?.substring(0, 10) ??
                  'Unknown Date', // Extract date in YYYY-MM-DD format
              'NoticeName': item['name'] ?? 'No Name',
              'NoticeDec': item['purpose'] ?? 'No Description',
            });
          }
          isLoading = false; // Data has been loaded
        });
      } else {
        // Handle error response
        print('Failed to fetch data: ${response.statusCode}');
        setState(() {
          isLoading = false; // Stop loading even if there is an error
        });
      }
    } catch (e) {
      print('Error fetching data: $e');
      setState(() {
        isLoading = false; // Stop loading if there's an exception
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(child: CircularProgressIndicator()) // Show loading indicator
        : SingleChildScrollView(
            child: Column(
              children: noticeBoardList.asMap().entries.map((entry) {
                int index = entry.key;
                Map<String, String?> noticeBoardListMap = entry.value;

                return Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(16.0),
                          topRight: Radius.circular(16.0),
                        ),
                        color: index % 2 == 0
                            ? const Color.fromRGBO(93, 216, 208, 0.14)
                            : const Color.fromRGBO(230, 230, 230, 1),
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            'images/calendar.png',
                            width: 20,
                            height: 20,
                            color: index % 2 == 0
                                ? const Color.fromRGBO(93, 216, 208, 1)
                                : const Color.fromRGBO(78, 116, 249, 1),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            noticeBoardListMap['Date'] ?? 'Date',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                              fontSize: 10,
                              color: index % 2 == 0
                                  ? const Color.fromRGBO(93, 216, 208, 1)
                                  : const Color.fromRGBO(78, 116, 249, 1),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.fromLTRB(
                          MediaQuery.of(context).size.width * 0.05,
                          8,
                          MediaQuery.of(context).size.width * 0.05,
                          16),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(16.0),
                          bottomRight: Radius.circular(16.0),
                        ),
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Text(
                              noticeBoardListMap['NoticeName']!,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: Color.fromRGBO(182, 182, 182, 1),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Text(
                              noticeBoardListMap['NoticeDec']!,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 12,
                                color: Color.fromRGBO(0, 0, 0, 1),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16.0), // Add space between each card
                  ],
                );
              }).toList(),
            ),
          );
  }
}
