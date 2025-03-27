import 'package:flutter/material.dart';
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/principalModule/StudentLeave/LeaveDetial.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class StudentleaveHometabs extends StatefulWidget {
  const StudentleaveHometabs({super.key});

  @override
  _StudentleaveHometabsState createState() => _StudentleaveHometabsState();
}

class _StudentleaveHometabsState extends State<StudentleaveHometabs> {
  bool isLoading = true;
  List<Map<String, dynamic>> leaveHistoryList = [];

  @override
  void initState() {
    super.initState();
    getStudentLeave();
  }

  Future<void> getStudentLeave() async {
    if (!mounted) return;
    setState(() => isLoading = true);

    try {
      final Uri apiUrl = Uri.parse(
          '${ServerUser().baseUrl}/api/academic/${ServerUser().userId}/student/staff/leave/');
      final response = await http.get(
        apiUrl,
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        try {
          final Map<String, dynamic> data = json.decode(response.body);
          if (data.containsKey('results') && data['results'] is List) {
            setState(() {
              leaveHistoryList =
                  List<Map<String, dynamic>>.from(data['results']);
            });
          } else {
            setState(() => leaveHistoryList = []);
          }
        } catch (e) {
          print('Error parsing JSON: $e');
          setState(() => leaveHistoryList = []);
        }
      } else {
        print('Failed to fetch leave history. Status: ${response.statusCode}');
        print('Response body: ${response.body}');
        setState(() => leaveHistoryList = []);
      }
    } catch (e) {
      print("Error fetching leave data: $e");
      setState(() => leaveHistoryList = []);
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  Color getBackgroundColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return const Color.fromARGB(255, 239, 251, 250);
      case 'pending':
        return const Color.fromARGB(255, 249, 249, 219);
      case 'rejected':
        return const Color.fromARGB(255, 250, 227, 227);
      default:
        return const Color.fromARGB(255, 249, 249, 219);
    }
  }

  Color getTextColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return const Color.fromARGB(255, 93, 216, 208);
      case 'pending':
        return const Color.fromARGB(255, 205, 207, 75);
      case 'rejected':
        return const Color.fromARGB(255, 255, 89, 89);
      default:
        return const Color.fromARGB(255, 205, 207, 75);
    }
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(child: CircularProgressIndicator())
        : SingleChildScrollView(
            child: Column(
              children: leaveHistoryList.isEmpty
                  ? [const Center(child: Text("No leave history found"))]
                  : leaveHistoryList
                      .map((leave) => _buildLeaveItem(leave))
                      .toList(),
            ),
          );
  }

  Widget _buildLeaveItem(Map<String, dynamic> leave) {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color.fromRGBO(147, 147, 147, 0.04),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                          image: NetworkImage(
                              leave['applicant_detail']['image'] ?? ""),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        leave['applicant_detail']['name'] ?? "Unknown",
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        leave['applicant_detail']['member_of'] ?? "Unknown",
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: null,
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(
                    getBackgroundColor(leave['status'] ?? ""),
                  ),
                ),
                child: Text(
                  leave['status'] ?? "",
                  style: TextStyle(
                    color: getTextColor(leave['status'] ?? ""),
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Reason',
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => Leavedetial(
                              leave: leave,
                            )),
                  );
                },
                child: const Row(
                  children: [
                    Text(
                      "View more Details",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                        color: Color.fromRGBO(78, 116, 249, 1),
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Color.fromRGBO(78, 116, 249, 1),
                      size: 14,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color.fromRGBO(244, 245, 246, 1),
            ),
            child: Text(
              leave['reason'] ?? "No reason provided",
              style: const TextStyle(
                color: Color.fromRGBO(111, 111, 121, 1),
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
