// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/studentmodule/Suggestions/buildCardSuggestions.dart';

class ViewAllSuggestions extends StatefulWidget {
  const ViewAllSuggestions({super.key});

  @override
  State<ViewAllSuggestions> createState() => _ViewAllSuggestionsState();
}

class _ViewAllSuggestionsState extends State<ViewAllSuggestions> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Suggestions',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
              const SizedBox(
                height: 10,
              ),
              BuildCardSuggestions(
                  title: 'English',
                  description: 'Testing With Islah Video',
                  date: '2024-02-20'),
              BuildCardSuggestions(
                  title: 'English',
                  description: 'Testing With Islah Video',
                  date: '2024-02-20'),
              BuildCardSuggestions(
                  title: 'English',
                  description: 'Testing With Islah Video',
                  date: '2024-02-20'),
            ],
          ),
        ),
      ),
    );
  }
}
