import 'package:flutter/material.dart';

class DateSheetDetailCard extends StatefulWidget {
  const DateSheetDetailCard({super.key});

  @override
  State<DateSheetDetailCard> createState() => _DateSheetDetailCardState();
}

class _DateSheetDetailCardState extends State<DateSheetDetailCard> {
  List<Map<String, String?>> dateSheet = [
    {
      'Subject': "Math",
      'Teacher': 'Javad',
      'Exam Date': '2024-01-11',
      'Start Date': '2024-01-11',
      'End Date': '2024-01-11',
    },
    {
      'Subject': "Science",
      'Teacher': 'Ali',
      'Exam Date': '2024-01-12',
      'Start Date': '2024-01-12',
      'End Date': '2024-01-12',
    },
    {
      'Subject': "History",
      'Teacher': 'Sara',
      'Exam Date': '2024-01-13',
      'Start Date': '2024-01-13',
      'End Date': '2024-01-13',
    },
    {
      'Subject': "Geography",
      'Teacher': 'NA',
      'Exam Date': 'NA',
      'Start Date': 'NA',
      'End Date': 'NA',
    }
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: dateSheet.map((dateSheetMap) {
          return Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16.0),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.0),
                    topRight: Radius.circular(16.0),
                  ),
                  color: Color.fromRGBO(93, 216, 208, 0.14),
                ),
                child: Text(
                  dateSheetMap['Subject'] ?? 'Subject',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color.fromRGBO(93, 216, 208, 1),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(149, 134, 251, 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 3.0,
                      blurRadius: 5.0,
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Teacher',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                    ),
                    Text(
                      dateSheetMap['Teacher'] ?? 'Teacher',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Color.fromRGBO(255, 255, 255, 1),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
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
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          flex: 2,
                          child: Padding(
                            padding: EdgeInsets.only(top: 5),
                            child: Text(
                              'Exam Date',
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Color.fromRGBO(91, 76, 65, 1),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Text(
                              dateSheetMap['Exam Date']!,
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Color.fromRGBO(91, 76, 65, 1),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Expanded(
                          flex: 2,
                          child: Padding(
                            padding: EdgeInsets.only(top: 5),
                            child: Text(
                              'Start Date',
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Color.fromRGBO(91, 76, 65, 1),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Text(
                              dateSheetMap['Start Date']!,
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Color.fromRGBO(91, 76, 65, 1),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Expanded(
                          flex: 2,
                          child: Padding(
                            padding: EdgeInsets.only(top: 5),
                            child: Text(
                              'End Date',
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Color.fromRGBO(91, 76, 65, 1),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Text(
                              dateSheetMap['End Date']!,
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Color.fromRGBO(91, 76, 65, 1),
                              ),
                            ),
                          ),
                        ),
                      ],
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
