// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/NoticeBoard/NoticeBoardtabs.dart';
import 'package:school_mentor/tutorialButton.dart';

class NoticeBoard extends StatefulWidget {
  const NoticeBoard({super.key});

  @override
  State<NoticeBoard> createState() => _NoticeBoardState();
}

class _NoticeBoardState extends State<NoticeBoard> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'NoticeBoard',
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
              NoticeBoardTabs(),
            ],
          ),
        ),
      ),
    );
  }
}
