// ignore_for_file: must_be_immutable, prefer_typing_uninitialized_variables, non_constant_identifier_names, file_names

import 'package:flutter/material.dart';
// import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/principalModule/Academics/lessonplan/NoteBookReview.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/principalModule/quiz/question.dart';

class NoteBookDetail extends StatefulWidget {
  final String dlp;
  final String topic;
  final lessonPlanId;
  final syllabus_id;
  final calss_id;

  NoteBookDetail(
      {super.key,
      required this.lessonPlanId,
      required this.calss_id,
      required this.syllabus_id,
      required this.dlp,
      required this.topic});

  List<Question> questions = [
    Question(
      questionText: "What is the color of an orange?",
      answers: ["Red", "Yellow", "Orange", "Blue"],
      correctAnswerIndex: 2,
    ),
    Question(
      questionText: "What is the capital of France?",
      answers: ["London", "Berlin", "Madrid", "Paris"],
      correctAnswerIndex: 3,
    ),
    Question(
      questionText: "Which planet is known as the Red Planet?",
      answers: ["Earth", "Mars", "Jupiter", "Saturn"],
      correctAnswerIndex: 1,
    ),
    Question(
      questionText: "What is the largest mammal in the world?",
      answers: ["Elephant", "Blue Whale", "Great White Shark", "Giraffe"],
      correctAnswerIndex: 1,
    ),
    Question(
      questionText: "Who wrote 'To Kill a Mockingbird'?",
      answers: [
        "Harper Lee",
        "Mark Twain",
        "Ernest Hemingway",
        "F. Scott Fitzgerald"
      ],
      correctAnswerIndex: 0,
    ),
    Question(
      questionText: "What is the square root of 64?",
      answers: ["6", "7", "8", "9"],
      correctAnswerIndex: 2,
    ),
    Question(
      questionText: "Which element has the chemical symbol 'O'?",
      answers: ["Gold", "Oxygen", "Osmium", "Oganesson"],
      correctAnswerIndex: 1,
    ),
    Question(
      questionText: "In which year did World War II end?",
      answers: ["1943", "1944", "1945", "1946"],
      correctAnswerIndex: 2,
    ),
    Question(
      questionText: "Who painted the Mona Lisa?",
      answers: [
        "Vincent van Gogh",
        "Pablo Picasso",
        "Leonardo da Vinci",
        "Claude Monet"
      ],
      correctAnswerIndex: 2,
    ),
    Question(
      questionText: "Which gas do plants absorb from the atmosphere?",
      answers: ["Oxygen", "Hydrogen", "Carbon Dioxide", "Nitrogen"],
      correctAnswerIndex: 2,
    ),
  ];

  @override
  State<NoteBookDetail> createState() => _NoteBookDetailState();
}

class _NoteBookDetailState extends State<NoteBookDetail> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Note Book Detail',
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
            children: [
              const TutorialButton(),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 1,
                    height: 112,
                    color: const Color.fromARGB(86, 158, 158, 158),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width / 2.275,
                        height: 1,
                        color: const Color.fromARGB(86, 158, 158, 158),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      const Text(
                        ' DPL No.',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Colors.black),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width / 2.275,
                        height: 1,
                        color: const Color.fromARGB(86, 158, 158, 158),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      const Text(
                        ' Time',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Colors.black),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width / 2.275,
                        height: 1,
                        color: const Color.fromARGB(86, 158, 158, 158),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      const Text(
                        ' Topic',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Colors.black),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width / 2.275,
                        height: 1,
                        color: const Color.fromARGB(86, 158, 158, 158),
                      ),
                    ],
                  ),
                  Container(
                    width: 1,
                    height: 112,
                    color: const Color.fromARGB(86, 158, 158, 158),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width / 2.275,
                        height: 1,
                        color: const Color.fromARGB(86, 158, 158, 158),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Text(
                        " ${widget.dlp}",
                        style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Colors.black),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width / 2.275,
                        height: 1,
                        color: const Color.fromARGB(86, 158, 158, 158),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      const Text(
                        ' 40 min',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Colors.black),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width / 2.275,
                        height: 1,
                        color: const Color.fromARGB(86, 158, 158, 158),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Text(
                        " ${widget.topic}",
                        style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: Colors.black),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width / 2.275,
                        height: 1,
                        color: const Color.fromARGB(86, 158, 158, 158),
                      ),
                    ],
                  ),
                  Container(
                    width: 1,
                    height: 112,
                    color: const Color.fromARGB(86, 158, 158, 158),
                  ),
                ],
              ),
              _buildListOFDetail(
                  titel: 'Start Learning Outcomes',
                  description:
                      'Lorem ipsum dolor sit amet consectetur. Fames massa vivamus morbi arcu. Semper non a eget facilisi rhoncus etiam mauris. Malesuada.',
                  onChanged: () {}),
              _buildListOFDetail(
                  titel: 'Start Learning Outcomes',
                  description:
                      'Lorem ipsum dolor sit amet consectetur. Fames massa vivamus morbi arcu. Semper non a eget facilisi rhoncus etiam mauris. Malesuada.',
                  onChanged: () {}),
              _buildListOFDetail(
                  titel: 'Start Learning Outcomes',
                  description:
                      'Lorem ipsum dolor sit amet consectetur. Fames massa vivamus morbi arcu. Semper non a eget facilisi rhoncus etiam mauris. Malesuada.',
                  onChanged: () {}),
              RoundedButton(
                  textColor: Colors.white,
                  color: const Color.fromRGBO(78, 116, 249, 1),
                  text: 'Next',
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NoteBookreview(
                            questions: widget.questions,
                            skippedQuestions: 2,
                            calss_id: widget.calss_id,
                            lessonPlanId: widget.lessonPlanId,
                            syllabus_id: widget.syllabus_id,
                          ),
                        ));
                  })
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildListOFDetail({
    required String titel,
    required String description,
    required Function() onChanged,
  }) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 10),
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
            titel,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 12,
              color: Color.fromRGBO(93, 216, 208, 1),
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 10),
          width: double.infinity,
          padding: const EdgeInsets.all(16.0),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16.0),
                bottomRight: Radius.circular(16.0),
              ),
              color: Colors.white),
          child: Text(
            description,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 12,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}
