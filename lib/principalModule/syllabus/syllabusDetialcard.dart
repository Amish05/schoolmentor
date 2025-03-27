import 'package:flutter/material.dart';

class syllabusDetailCard extends StatefulWidget {
  const syllabusDetailCard({super.key});

  @override
  State<syllabusDetailCard> createState() => _syllabusDetailCardState();
}

class _syllabusDetailCardState extends State<syllabusDetailCard> {
  List<Map<String, String?>> syllabus = [
    {
      'Subject': "Math",
      'Teacher': 'Javad',
      'Uploaded': 'Not Uploaded',
      'Detail':
          'I hope this comprehensive guidance aids you in finding a suitable solution for your Flutter project',
    },
    {
      'Subject': "Science",
      'Teacher': 'Ali',
      'Uploaded': 'Not Uploaded',
      'Detail':
          'I hope this comprehensive guidance aids you in finding a suitable solution for your Flutter project',
    },
    {
      'Subject': "History",
      'Teacher': 'Sara',
      'Uploaded': 'Uploaded',
      'Detail':
          'I hope this comprehensive guidance aids you in finding a suitable solution for your Flutter project',
    },
    {
      'Subject': "Geography",
      'Teacher': 'NA',
      'Uploaded': 'NA',
      'Detail': 'NA',
    }
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: syllabus.map((syllabusMap) {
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
                  syllabusMap['Subject'] ?? 'Subject',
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
                      syllabusMap['Teacher'] ?? 'Teacher',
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
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: const Color.fromRGBO(
                                          226, 223, 223, 1),
                                      width: 1),
                                  borderRadius: BorderRadius.circular(5)),
                              child: Text(
                                syllabusMap['Uploaded']!,
                                textAlign: TextAlign.left,
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                  color: Color.fromRGBO(91, 76, 65, 1),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: const Color.fromRGBO(
                                          226, 223, 223, 1),
                                      width: 1),
                                  borderRadius: BorderRadius.circular(5)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Details',
                                    textAlign: TextAlign.left,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: Color.fromRGBO(143, 143, 143, 1),
                                    ),
                                  ),
                                  Text(
                                    syllabusMap['Detail']!,
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: Color.fromRGBO(91, 76, 65, 1),
                                    ),
                                  ),
                                ],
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
