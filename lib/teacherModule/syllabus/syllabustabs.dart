// ignore_for_file: camel_case_types, library_private_types_in_public_api, use_key_in_widget_constructors, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:school_mentor/_buildDropdown.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/teacherModule/syllabus/ViewSyllabus.dart';

class syllabusTabs extends StatefulWidget {
  @override
  _syllabusTabsState createState() => _syllabusTabsState();
}

class _syllabusTabsState extends State<syllabusTabs> {
  late String selectedClass;
  late String selectedSection;
  late String selectedSubject;
  late String selectedExam;
  late String selectedTerm;
  late String selectedMonth;
  late String selectedYear;
  late String YearLabel;
  late String MonthLabel;
  late String TermLabel;
  late String ClassLabel;
  late String SectionLabel;
  late String SubjectLabel;
  late String ExamLabel;
  late List<String> Month;
  late List<String> Year;
  late List<String> Term;
  late List<String> Class;
  late List<String> Section;
  late List<String> Subject;
  late List<String> Exam;
  final PageController _pageController = PageController();
  bool isloading = false;
  final List<String> Syllabus_tab = [
    'Upload',
    'Syllabus View',
  ];
  int selectedIndex = 0;
  @override
  void initState() {
    super.initState();
    TermLabel = 'Term';
    ClassLabel = 'Class';
    SectionLabel = 'Section';
    SubjectLabel = 'Subject';
    ExamLabel = 'Exam';
    MonthLabel = 'Month';
    YearLabel = 'Year';
    int currentYear = DateTime.now().year;
    Year = List.generate(5, (index) => (currentYear - index).toString());
    Class = [
      'Class 1',
      'Class 2',
      'Class 3',
      'Class 4',
      'Class 5',
      'Class 6',
    ];
    Month = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    Term = [
      'Term 1',
      'Term 2',
      'Term 3',
      'Term 4',
      'Term 5',
      'Term 6',
    ];

    Section = [
      'A',
      'B',
      'C',
      'D',
      'E',
    ];

    Subject = [
      'Mathematics',
      'Science',
      'English',
      'History',
      'Geography',
      'Computer Science',
    ];

    Exam = [
      'Midterm',
      'Final',
      'Quiz 1',
      'Quiz 2',
      'Term Paper',
    ];
    selectedClass = Class.first;
    selectedSection = Section.first;
    selectedSubject = Subject.first;
    selectedExam = Exam.first;
    selectedTerm = Term.first;
    selectedMonth = Month.first;
    selectedYear = Year.first;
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: Syllabus_tab.asMap().entries.map((entry) {
              int index = entry.key;
              String syllabusValue = entry.value;
              return GestureDetector(
                onTap: () {
                  setState(() => selectedIndex = index);
                  _pageController.animateToPage(index,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut);
                },
                child: Column(
                  children: [
                    Text(
                      syllabusValue,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          color: selectedIndex == index
                              ? Colors.blue
                              : const Color.fromARGB(255, 117, 129, 143),
                          fontWeight: FontWeight.w400),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      height: 2,
                      width: screenWidth * 0.45,
                      color: selectedIndex == index
                          ? Colors.blue
                          : const Color.fromARGB(255, 117, 129, 143),
                    )
                  ],
                ),
              );
            }).toList(),
          ),
          Expanded(
            child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                children: [
                  _buildUploadContent(),
                  _buildSyllabusViewContent(),
                ]),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(
            height: 15,
          ),
          Container(
            padding: const EdgeInsets.all(10),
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
              children: [
                buildDropdownField(
                  context: context,
                  isLoading: isloading,
                  noDataMessage: 'No Class Available',
                  labelText: 'Class',
                  value: selectedClass,
                  items: Class.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() {
                    selectedClass = value!;
                    ClassLabel = value;
                  }),
                ),
                buildDropdownField(
                  context: context,
                  isLoading: isloading,
                  noDataMessage: 'No Section Available',
                  labelText: 'Section',
                  value: selectedSection.toString(),
                  items: Section.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() {
                    selectedSection = value!;
                    SectionLabel = value;
                  }),
                ),
                buildDropdownField(
                  context: context,
                  isLoading: isloading,
                  noDataMessage: "No Term Available",
                  labelText: 'Term',
                  value: selectedTerm.toString(),
                  items: Term.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() {
                    selectedTerm = value!;
                    TermLabel = value;
                  }),
                ),
                buildDropdownField(
                  context: context,
                  isLoading: isloading,
                  noDataMessage: 'No Exam Available',
                  labelText: 'Exam',
                  value: selectedExam.toString(),
                  items: Exam.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() {
                    selectedExam = value!;
                    ExamLabel = value;
                  }),
                ),
                const SizedBox(height: 20.0),
                Padding(
                  padding: const EdgeInsets.only(left: 14, right: 14),
                  child: RoundedButton(
                      textColor: Colors.black,
                      color: const Color.fromARGB(255, 255, 255, 255),
                      text: 'Load Data',
                      onPressed: () {
                        print('Load Data');
                      }),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: const Color.fromARGB(255, 247, 248, 249),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 5,
                  blurRadius: 9,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const Column(
                  children: [
                    Text(
                      'Subject',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 10,
                        color: Colors.black,
                        height: 2,
                      ),
                    ),
                    Text(
                      'Urdu',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: Colors.black,
                        height: 2,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.4,
                  height: 59,
                ),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Colors.black,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              style: const TextStyle(
                fontFamily: 'Poppins',
              ),
              controller:
                  TextEditingController(text: "Enter Syllabus Details..."),
              decoration: const InputDecoration(
                  labelText: 'Details',
                  border: InputBorder.none,
                  labelStyle: TextStyle(
                    fontFamily: 'Poppins',
                  )),
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          GestureDetector(
            onTap: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'images/document-upload.png',
                  width: 24,
                  height: 24,
                ),
                const Text(
                  " Submit",
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Color.fromARGB(255, 78, 116, 249),
                    height: 2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 20,
          )
        ],
      ),
    );
  }

  Widget _buildSyllabusViewContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(
            height: 15,
          ),
          Container(
            padding: const EdgeInsets.all(10),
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
              children: [
                buildDropdownField(
                  context: context,
                  isLoading: isloading,
                  noDataMessage: 'No Class Available',
                  labelText: 'Class',
                  value: selectedClass,
                  items: Class.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() {
                    selectedClass = value!;
                    ClassLabel = value;
                  }),
                ),
                buildDropdownField(
                  context: context,
                  isLoading: isloading,
                  noDataMessage: 'No Section Available',
                  labelText: 'Section',
                  value: selectedSection.toString(),
                  items: Section.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() {
                    selectedSection = value!;
                    SectionLabel = value;
                  }),
                ),
                buildDropdownField(
                  context: context,
                  isLoading: isloading,
                  noDataMessage: 'No Exam Available',
                  labelText: 'Exam',
                  value: selectedExam.toString(),
                  items: Exam.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() {
                    selectedExam = value!;
                    ExamLabel = value;
                  }),
                ),
                buildDropdownField(
                  context: context,
                  isLoading: isloading,
                  noDataMessage: 'No Term Available',
                  labelText: 'Term',
                  value: selectedTerm.toString(),
                  items: Term.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() {
                    selectedTerm = value!;
                    TermLabel = value;
                  }),
                ),
                buildDropdownField(
                  context: context,
                  isLoading: isloading,
                  noDataMessage: 'No Subject Available',
                  labelText: 'Subject',
                  value: selectedSubject.toString(),
                  items: Subject.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) => setState(() {
                    selectedSubject = value!;
                    SubjectLabel = value;
                  }),
                ),
                Row(
                  children: [
                    _buildDropdownFieldSmall(
                      labelText: 'Month',
                      value: selectedMonth.toString(),
                      items: Month,
                      onChanged: (value) => setState(() {
                        selectedMonth = value!;
                        MonthLabel = value;
                      }),
                    ),
                    _buildDropdownFieldSmall(
                      labelText: 'Year',
                      value: selectedYear.toString(),
                      items: Year,
                      onChanged: (value) => setState(() {
                        selectedYear = value!;
                        YearLabel = value;
                      }),
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: RoundedButton(
                textColor: Colors.white,
                color: const Color.fromRGBO(78, 116, 249, 1),
                text: 'View',
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ViewSyllabus(),
                      ));
                }),
          ),
          const SizedBox(
            height: 10,
          )
        ],
      ),
    );
  }

  Widget _buildSubjectsList({
    required String subjectName,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromARGB(255, 247, 248, 249),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 5,
              blurRadius: 20,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              children: [
                const Text(
                  'Subject',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 10,
                    color: Colors.black,
                    height: 2,
                  ),
                ),
                Text(
                  subjectName,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Colors.black,
                    height: 2,
                  ),
                ),
              ],
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.35,
              height: 59,
            ),
            GestureDetector(
              onTap: onPressed,
              child: const Row(
                children: [
                  Text(
                    'View Details',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.blue,
                      height: 2,
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_right_rounded,
                    color: Colors.blue,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownFieldSmall({
    required String labelText,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      height: 52,
      width: MediaQuery.of(context).size.width / 3,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color.fromARGB(150, 255, 255, 255),
      ),
      child: Center(
        child: Padding(
          padding:
              const EdgeInsets.only(top: 8, left: 10, right: 11, bottom: 8),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(left: 5.5),
              child: DropdownButtonFormField<String>(
                value: value,
                isExpanded: true,
                dropdownColor: const Color.fromARGB(245, 199, 186, 232),
                decoration: const InputDecoration.collapsed(hintText: ''),
                icon: const Icon(Icons.keyboard_arrow_down_rounded,
                    color: Colors.white),
                items: items
                    .map((item) => DropdownMenuItem<String>(
                          value: item,
                          child: Text(
                            item,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              color: Colors.white,
                            ),
                          ),
                        ))
                    .toList(),
                onChanged: items.isNotEmpty ? onChanged : null,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
