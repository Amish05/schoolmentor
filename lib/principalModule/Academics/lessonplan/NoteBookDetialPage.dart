// ignore_for_file: must_be_immutable, prefer_typing_uninitialized_variables, non_constant_identifier_names, file_names

import 'package:flutter/material.dart';
// import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/principalModule/Academics/lessonplan/NoteBookReview.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/principalModule/quiz/question.dart';

class NoteBookDetail extends StatefulWidget {
  final String dlp;
  final Notebooklessonplan;
  final syllabus_id;
  final SelectedNoteBookName;
  final calss_id;
  NoteBookDetail({
    super.key,
    required this.Notebooklessonplan,
    required this.SelectedNoteBookName,
    required this.calss_id,
    required this.syllabus_id,
    required this.dlp,
  });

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
                        widget.dlp,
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
                      Text(
                        widget.Notebooklessonplan['time_duration'].toString(),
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
                      Text(
                        widget.Notebooklessonplan['topic'],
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
                  titel: 'Student learning objective',
                  description:
                      widget.Notebooklessonplan['student_learning_objective'],
                  onChanged: () {}),
              _buildListOFDetail(
                  titel: 'Student development',
                  description: widget.Notebooklessonplan['development'],
                  onChanged: () {}),
              const SizedBox(
                height: 10,
              ),
              RoundedButton(
                  textColor: Colors.white,
                  color: const Color.fromRGBO(78, 116, 249, 1),
                  text: 'Next',
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NoteBookreview(
                            Notebooklessonid:
                                widget.Notebooklessonplan['id'].toString(),
                            Questiontype:
                                widget.Notebooklessonplan['question_field'],
                            calss_id: widget.calss_id,
                            noteBookTopic: widget.Notebooklessonplan['topic'],
                            SelectedNoteBookName: widget.SelectedNoteBookName,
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
