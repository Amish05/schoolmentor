// ignore_for_file: camel_case_types, library_private_types_in_public_api, use_key_in_widget_constructors, non_constant_identifier_names

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:school_mentor/studentmodule/Suggestions/ViewAllSuggestion.dart';
import 'package:school_mentor/studentmodule/Suggestions/buildCardSuggestions.dart';
import 'package:school_mentor/roundButton.dart';

class Suggestionshome extends StatefulWidget {
  @override
  _SuggestionshomeState createState() => _SuggestionshomeState();
}

class _SuggestionshomeState extends State<Suggestionshome> {
  TextEditingController suggestionSubject = TextEditingController();
  TextEditingController suggestionDec = TextEditingController();

  late String selectedSuggestionsAbout;

  late String SuggestionsAboutLabel;

  late List<String> SuggestionsAbout;

  @override
  void initState() {
    super.initState();
    SuggestionsAboutLabel = 'SuggestionsAbout';

    SuggestionsAbout = [
      'About School',
      'About teacher 1',
      'About teacher 2',
      'About teacher 3',
      'About teacher 4',
    ];

    selectedSuggestionsAbout = SuggestionsAbout.first;
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    // double screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      width: screenWidth * 0.9,
      // height: screenHeight * 0.72,
      child: Column(
        children: [
          _buildUploadContent(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '  My Suggestions',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Color.fromRGBO(51, 51, 51, 1),
                ),
              ),
              TextButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ViewAllSuggestions(),
                        ));
                  },
                  child: Row(
                    children: [
                      const Text(
                        'View All',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Color.fromRGBO(51, 51, 51, 1),
                        ),
                      ),
                      Container(
                        height: 19,
                        width: 19,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color.fromRGBO(236, 176, 205, 1)),
                        child: const Center(
                          child: Text(
                            '06',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w800,
                              fontSize: 8,
                              color: Color.fromRGBO(255, 255, 255, 1),
                            ),
                          ),
                        ),
                      )
                    ],
                  )),
            ],
          ),
          BuildCardSuggestions(
              title: 'English',
              description: 'Testing With Islah Video',
              date: '2024-02-20')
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
                _buildDropdownField(
                  labelText: 'SuggestionsAbout',
                  value: selectedSuggestionsAbout.toString(),
                  items: SuggestionsAbout,
                  onChanged: (value) => setState(() {
                    selectedSuggestionsAbout = value!;
                    SuggestionsAboutLabel = value;
                  }),
                ),
                _buildTextBox(
                    labelText: "Enter Subject",
                    textcontrolor: suggestionSubject),
                _buildTextBox(
                    labelText: "Description", textcontrolor: suggestionDec),
                const SizedBox(height: 20.0),
                Padding(
                  padding: const EdgeInsets.only(left: 14, right: 14),
                  child: RoundedButton(
                      textColor: Colors.black,
                      color: const Color.fromARGB(255, 255, 255, 255),
                      text: 'Submit',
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
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String labelText,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      height: 52,
      width: MediaQuery.of(context).size.width * 0.9,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color.fromARGB(150, 255, 255, 255),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 8, left: 10, right: 10, bottom: 8),
          child: DropdownButtonFormField<String>(
            value: value,
            isExpanded: true,
            dropdownColor: const Color.fromARGB(150, 255, 255, 255),
            decoration: const InputDecoration.collapsed(hintText: ''),
            icon: const Icon(Icons.keyboard_arrow_down_rounded,
                color: Colors.white),
                hint: Text(
                    // Set hint to show when nothing is chosen
                    labelText,
                    style: const TextStyle(
                        fontSize: 18, color: Color.fromARGB(255, 77, 74, 74)),
                  ),
            items: items
                .map((item) => DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(
                            fontFamily: 'Poppins', color: Colors.black),
                      ),
                    ))
                .toList(),
            onChanged: items.isNotEmpty ? onChanged : null,
          ),
        ),
      ),
    );
  }

  Widget _buildTextBox({
    required String labelText,
    required TextEditingController textcontrolor,
  }) {
    return Container(
      height: 52,
      width: MediaQuery.of(context).size.width * 0.9,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color.fromARGB(150, 255, 255, 255),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 8, left: 10, right: 10, bottom: 15),
        child: TextField(
          controller: textcontrolor,
          style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Colors.white),
          cursorColor: Colors.white,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: labelText,
            hintStyle: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Color.fromRGBO(255, 255, 255, 0.31),
            ),
          ),
        ),
      ),
    );
  }
}
