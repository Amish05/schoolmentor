import 'package:flutter/material.dart';
import 'package:school_mentor/_buildDropdown.dart';

class ResultsTab extends StatefulWidget {
  const ResultsTab({super.key});

  @override
  _ResultsTabState createState() => _ResultsTabState();
}

class _ResultsTabState extends State<ResultsTab> {
  late String selectedGrade;
  late String selectedSection;
  late String selectedSubject;
  late String GradeLabel;
  late String SectionLabel;
  late String SubjectLabel;
  late List<String> Grade;
  late List<String> Section;
  late List<String> Subject;
  late TextEditingController TotalMarks;
  bool isloading = false;
  @override
  void initState() {
    super.initState();
    selectedGrade = 'Grade';
    selectedSection = 'Section';
    selectedSubject = 'Subject';
    GradeLabel = 'Grade';
    SectionLabel = 'Section';
    SubjectLabel = 'Subject';
    Grade = [
      'Grade 1',
      'Grade 2',
      'Grade 3',
      'Grade 4',
      'Grade 5',
      'Grade 6',
    ];

    Section = [
      'A',
      'B',
      'C',
      'D',
      'E',
    ];
    Subject = [
      '1st Subject',
      '2nd Subject',
      '3rd Subject',
      '4th Subject',
    ];

    selectedGrade = Grade.first;
    selectedSection = Section.first;
    selectedSubject = Subject.first;

    TotalMarks = TextEditingController();
  }

  @override
  void dispose() {
    TotalMarks.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        children: [
          _buildUploadContent(),
          const SizedBox(
            height: 10,
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
                color: const Color.fromARGB(86, 158, 158, 158),
                borderRadius: BorderRadius.circular(10)),
            child: TextField(
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              controller: TotalMarks,
              decoration: const InputDecoration(
                labelText: 'Total Marks',
                hintText: 'Enter Total Number',
                border: InputBorder.none,
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                labelStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadContent() {
    return Container(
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
            noDataMessage: 'No Grade Available',
            labelText: 'Grade',
            value: selectedGrade,
            items: Grade.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }).toList(),
            onChanged: (value) => setState(() {
              selectedGrade = value!;
              GradeLabel = value;
            }),
          ),
          buildDropdownField(
            context: context,
            isLoading: isloading,
            noDataMessage: 'No Section Available',
            labelText: 'Section',
            value: selectedSection,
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
            noDataMessage: 'No Subject Available',
            labelText: 'Subject',
            value: selectedSubject,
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
          const SizedBox(height: 10.0),
        ],
      ),
    );
  }
}
