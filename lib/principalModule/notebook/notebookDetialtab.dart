// ignore_for_file: non_constant_identifier_names, library_private_types_in_public_api, avoid_print

import 'package:flutter/material.dart';
import 'package:school_mentor/_buildDropdown.dart';
import 'package:school_mentor/roundButton.dart';

class notebookTab extends StatefulWidget {
  const notebookTab({super.key});

  @override
  _notebookTabState createState() => _notebookTabState();
}

class _notebookTabState extends State<notebookTab> {
  late String selectedClass;
  late String selectedSection;
  late String selectedTerm;
  late String ClassLabel;
  late String SectionLabel;
  late String TermLabel;
  late List<String> Class;
  late List<String> Section;
  late List<String> Term;
  bool isloading = false;
  void _showPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: MediaQuery.of(context).size.width * 0.3,
                height: 41.5,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('images/logowithtitel.png'),
                      fit: BoxFit.fitWidth),
                ),
              ),
              const SizedBox(height: 10.0),
              const Text(
                "Notebook",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8.0),
              const Text(
                "To access submission details, you should request your teachers to submit their lesson plans.",
                textAlign: TextAlign.start,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      "No",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      "Yes",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    selectedClass = 'Class';
    selectedSection = 'Section';
    selectedTerm = 'Term';
    ClassLabel = 'Class';
    SectionLabel = 'Section';
    TermLabel = 'Term';
    Class = [
      'Class 1',
      'Class 2',
      'Class 3',
      'Class 4',
      'Class 5',
      'Class 6',
    ];

    Section = [
      'A',
      'B',
      'C',
      'D',
      'E',
    ];
    Term = [
      '1st term',
      '2nd term',
      '3rd term',
      '4th term',
    ];

    selectedClass = Class.first;
    selectedSection = Section.first;
    selectedTerm = Term.first;
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      child: SizedBox(
        width: screenWidth * 0.9,
        child: Column(
          children: [
            _buildUploadContent(),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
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
                  noDataMessage: "No calss Available",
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
                const SizedBox(height: 10.0),
                Padding(
                  padding: const EdgeInsets.only(left: 12, right: 12),
                  child: RoundedButton(
                    textColor: Colors.black,
                    color: Colors.white,
                    text: 'View Details',
                    onPressed: () => _showPopup(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
