import 'package:flutter/material.dart';
import 'package:school_mentor/studentmodule/Suggestions/SuggestionDetail.dart';

class BuildCardSuggestions extends StatefulWidget {
  final String title;
  final String description;
  final String date;

  const BuildCardSuggestions({
    Key? key,
    required this.title,
    required this.description,
    required this.date,
  }) : super(key: key);

  @override
  State<BuildCardSuggestions> createState() => _BuildCardSuggestionsState();
}

class _BuildCardSuggestionsState extends State<BuildCardSuggestions> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10, bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color.fromRGBO(1, 4, 13, 1),
                ),
              ),
              Text(
                widget.description,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color.fromRGBO(1, 4, 13, 1),
                ),
              ),
              Text(
                widget.date,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: Color.fromRGBO(1, 4, 13, 1),
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SuggestionsDetial(
                      subject: widget.title,
                      description: widget.description,
                      yourRemarks: 'Parent Remarks : N/A',
                      principalRemarks: 'Testing Remarks on islah Video',
                    ),
                  ));
            },
            child: Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                color: const Color.fromRGBO(149, 134, 251, 1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Icon(Icons.keyboard_arrow_right_rounded),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
