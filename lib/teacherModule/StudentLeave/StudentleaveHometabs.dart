import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:school_mentor/teacherModule/StudentLeave/LeaveDetial.dart';
import 'package:school_mentor/teacherModule/StudentLeave/leaveList.dart';

class StudentleaveHometabs extends StatefulWidget {
  const StudentleaveHometabs({super.key});

  @override
  _StudentleaveHometabsState createState() => _StudentleaveHometabsState();
}

class _StudentleaveHometabsState extends State<StudentleaveHometabs> {
  late String dateFrom;
  late String dateTo;

  List<LeaveHistory> leaveHistoryList = [
    LeaveHistory(
      name: 'Noman Afzal',
      grade: 'VI',
      status: 'Rejected',
      reason: 'Lorem ipsum dolor sit Lorem ipsum dolor sit Lorem ipsum doll',
    ),
    LeaveHistory(
      name: 'Noman Afzal',
      grade: 'VI',
      status: 'Accepted',
      reason: 'Lorem ipsum dolor sit Lorem ipsum dolor sit Lorem ipsum doll',
    ),
    LeaveHistory(
      name: 'Noman Afzal',
      grade: 'VI',
      status: 'Accepted',
      reason: 'Lorem ipsum dolor sit Lorem ipsum dolor sit Lorem ipsum doll',
    ),
    LeaveHistory(
      name: 'Noman Afzal',
      grade: 'VI',
      status: 'Pending',
      reason: 'Lorem ipsum dolor sit Lorem ipsum dolor sit Lorem ipsum doll',
    ),
  ];

  Color getBackgroundColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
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
      case 'accepted':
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
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      child: Column(
        children:
            leaveHistoryList.map((leave) => _buildLeaveHistory(leave)).toList(),
      ),
    );
  }

  Widget _buildLeaveHistory(LeaveHistory leave) {
    return Container(
      padding: const EdgeInsets.only(top: 15, left: 10, right: 10, bottom: 15),
      margin: const EdgeInsets.only(bottom: 10),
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
                        leave.name,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Colors.black87,
                          height: 2,
                        ),
                      ),
                      Text(
                        'Grade: ${leave.grade}',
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
              ElevatedButton(
                onPressed: () {},
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all<Color>(
                    getBackgroundColor(leave.status),
                  ),
                ),
                child: Text(
                  leave.status,
                  style: TextStyle(
                    color: getTextColor(leave.status),
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Reason',
                  style: TextStyle(
                    color: Color.fromARGB(255, 1, 1, 1),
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
                          builder: (context) => Leavedetial(),
                        ));
                  },
                  child: const Row(
                    children: [
                      Text(
                        "View more Details",
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                            color: Color.fromRGBO(78, 116, 249, 1)),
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
          ),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color.fromRGBO(244, 245, 246, 1),
            ),
            child: Text(
              leave.reason,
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
