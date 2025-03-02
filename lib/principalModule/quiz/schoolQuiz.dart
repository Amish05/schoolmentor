import 'package:flutter/material.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/principalModule/quiz/subjectcard.dart';

class QuizSchool extends StatefulWidget {
  const QuizSchool({Key? key}) : super(key: key);

  @override
  _QuizSchoolState createState() => _QuizSchoolState();
}

class _QuizSchoolState extends State<QuizSchool> {
  bool isLoadingSections = false;
  List<Subject> subjects = [
    Subject(
        title: 'Mathematics', description: 'Learn about algebra and calculus'),
    Subject(title: 'Physics', description: 'Understand the laws of nature'),
    Subject(
        title: 'Chemistry',
        description: 'Study chemical reactions and compounds'),
    Subject(title: 'Biology', description: 'Explore the living world'),
    Subject(title: 'History', description: 'Delve into historical events'),
    Subject(
        title: 'Geography',
        description: 'Discover the physical features of Earth'),
    Subject(title: 'English', description: 'Improve your language skills'),
  ];

  List<String> classes = [
    'Grade-1',
    'Grade-2',
    'Grade-3',
    'Grade-4',
    'Grade-5',
  ];

  String selectedClass = 'Grade-1';

  @override
  Widget build(BuildContext context) {
    // double width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: const Text(
            'School Quiz',
            style: TextStyle(
              color: Colors.black,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TutorialButton(),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color.fromARGB(255, 255, 255, 255),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color.fromARGB(255, 17, 50, 105),
                            Color.fromARGB(255, 100, 51, 221),
                            Color.fromARGB(255, 91, 26, 153),
                          ],
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'School Quiz',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Colors.white,
                              height: 2,
                            ),
                          ),
                          const Text(
                            'Select Class and Subject',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                              fontSize: 20,
                              color: Colors.white,
                              height: 2,
                            ),
                          ),
                          _buildDropdownField(
                            labelTitel: 'Select Class',
                            labelText: selectedClass,
                            value: selectedClass,
                            items: classes.map((String classItem) {
                              return DropdownMenuItem<String>(
                                value: classItem,
                                child: Text(
                                  classItem,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: Color.fromARGB(255, 77, 74, 74),
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedClass = value!;
                              });
                            },
                            isLoading: isLoadingSections,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20.0),
                    RoundedButton(
                      textColor: Colors.white,
                      color: const Color.fromARGB(255, 78, 116, 249),
                      text: 'Select Subject',
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Container(
                              decoration: const BoxDecoration(
                                color: Color.fromARGB(255, 247, 246, 246),
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      child: Container(
                                        width: 106,
                                        height: 6,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(6),
                                          color: const Color.fromARGB(
                                              255, 217, 217, 217),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      selectedClass,
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                        color: Colors.black,
                                        height: 2,
                                      ),
                                    ),
                                  ),
                                  SubjectCard(
                                    subjectName: subjects,
                                  )
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String labelTitel,
    required String labelText,
    required String? value,
    required List<DropdownMenuItem<String>> items,
    required Function(String?) onChanged,
    required bool isLoading,
  }) {
    return Container(
      height: 52,
      width: MediaQuery.of(context).size.width * 1.5,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color.fromARGB(150, 255, 255, 255),
      ),
      child: Center(
        child: Padding(
          padding:
              const EdgeInsets.only(top: 8, left: 15, right: 10, bottom: 10),
          child: isLoading
              ? const CircularProgressIndicator(
                  color: Color.fromARGB(255, 93, 216, 208),
                )
              : DropdownButtonFormField<String>(
                  value: value,
                  isExpanded: true,
                  dropdownColor: const Color.fromARGB(211, 255, 255, 255),
                  decoration: const InputDecoration.collapsed(hintText: ''),
                  style: const TextStyle(
                    fontSize: 18,
                    color: Color.fromARGB(255, 77, 74, 74),
                  ),
                  icon: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Colors.white,
                  ),
                  hint: Text(
                    // Set hint to show when nothing is chosen
                    labelText,
                    style: const TextStyle(
                        fontSize: 18, color: Color.fromARGB(255, 77, 74, 74)),
                  ),
                  items: items,
                  onChanged: items.isNotEmpty ? onChanged : null,
                ),
        ),
      ),
    );
  }
}

class AnnouncementBottomSheet extends StatelessWidget {
  final String forWhom;
  final String date;
  final String details;

  AnnouncementBottomSheet({
    required this.forWhom,
    required this.date,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(Icons.close),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              Text(
                "Meeting in Conference",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 48), // Add space to balance the row
            ],
          ),
          SizedBox(height: 16),
          _buildInfoRow("Announcement For", forWhom),
          SizedBox(height: 8),
          _buildInfoRow("Announcement Date", date),
          SizedBox(height: 8),
          _buildInfoRow("Announcement Details", details),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}
