// ignore_for_file: camel_case_types, library_private_types_in_public_api, use_key_in_widget_constructors, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/principalModule/Academics/calendars/AcademicCalendarHomePagetabs.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class CalendersHome extends StatefulWidget {
  @override
  _CalendersHomeState createState() => _CalendersHomeState();
}

class _CalendersHomeState extends State<CalendersHome> {
  final List<String> Calenders_tab = [
    'Activities Calendar',
    'Academic Calendar',
  ];
  int selectedIndex = 0;
  late Future<List<dynamic>> futureActivitiesCalenderData;

  @override
  void initState() {
    super.initState();
    futureActivitiesCalenderData = fetchActivitiesCalenderData();
  }

  Future<List<dynamic>> fetchActivitiesCalenderData() async {
    final String apiUrl =
        "${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/activity-calendar/";

    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data =
            json.decode(response.body); // Directly decode as List

        return data; // No need to extract 'data' key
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
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: Calenders_tab.asMap().entries.map((entry) {
              int index = entry.key;
              String CalendersValue = entry.value;
              return GestureDetector(
                onTap: () => setState(() => selectedIndex = index),
                child: Container(
                  height: 59,
                  width: screenWidth * 0.4,
                  decoration: BoxDecoration(
                    color: selectedIndex == index
                        ? const Color.fromRGBO(78, 116, 249, 1)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      CalendersValue,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: selectedIndex == index
                            ? Colors.white
                            : Colors.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          Expanded(
            child: FutureBuilder<List<dynamic>>(
              future: futureActivitiesCalenderData,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return const Center(child: Text('Error loading data.'));
                } else {
                  return IndexedStack(
                    index: selectedIndex,
                    children: [
                      _buildActivitiesCalendarTab(snapshot.data ?? []),
                      const AcademicCalendarHomePagetabs(),
                    ],
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivitiesCalendarTab(List<dynamic> data) {
    if (data.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('images/clipboard-close.png'),
            const Text(
              'Woops',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            const Text(
              'Activities Not Found',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: data.length,
      itemBuilder: (context, index) {
        final item = data[index];

        return Card(
          margin: const EdgeInsets.all(8.0),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow('Name', item['name']),
                _buildDetailRow(
                    'Start Date', _formatDateTime(item['start_at'])),
                _buildDetailRow('End Date', _formatDateTime(item['end_at'])),
                _buildDetailRow('Purpose', item['purpose']),
                _buildDetailRow('Development', item['development']),
                _buildDetailRow('Resource Material', item['resource_material']),
                const Divider(), // Separator
                _buildDetailRow('School Name', item['school']['name']),
                _buildDetailRow('School Phone', item['school']['phone']),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String title, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120, // Fixed width for alignment
            child: Text(
              '$title:',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value ?? 'N/A', // Handle null values
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  /// Function to format date strings
  String _formatDateTime(String? dateTime) {
    if (dateTime == null || dateTime.isEmpty) return 'N/A';
    try {
      DateTime parsedDate = DateTime.parse(dateTime);
      return DateFormat('MMM d, yyyy - hh:mm a').format(parsedDate);
    } catch (e) {
      return dateTime; // Return raw value if parsing fails
    }
  }
}
