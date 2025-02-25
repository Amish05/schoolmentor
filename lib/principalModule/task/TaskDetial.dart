// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/task/TaskDetialdata.dart';

class TaskDetail extends StatefulWidget {
  const TaskDetail({super.key});

  @override
  State<TaskDetail> createState() => _TaskDetailState();
}

class _TaskDetailState extends State<TaskDetail> {
  final List<TaskDetialData> Tasks = [
    TaskDetialData(
        Detail:
            'Lorem ipsum dolor sit amet consectetur. Fames massa vivamus morbi arcu. Semper non a eget facilisi rhoncus etiam mauris. Malesuada. Lorem ipsum dolor sit amet consectetur. Fames massa vivamus morbi arcu. ',
        Comments: 'No Comments',
        Remarks:
            'Lorem ipsum dolor sit amet consectetur. Fames massa vivamus morbi arcu. Semper non a eget facilisi rhoncus etiam mauris. Malesuada. Lorem ipsum dolor sit amet consectetur. Fames massa vivamus morbi arcu. '),
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Tasks',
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
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color.fromRGBO(247, 248, 249, 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Details',
                      style: TextStyle(
                        color: Color.fromRGBO(143, 143, 143, 1),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      Tasks.first.Detail,
                      style: const TextStyle(
                        color: Color.fromRGBO(29, 29, 29, 0.7),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color.fromRGBO(247, 248, 249, 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Comments',
                      style: TextStyle(
                        color: Color.fromRGBO(143, 143, 143, 1),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      Tasks.first.Comments,
                      style: const TextStyle(
                        color: Color.fromRGBO(29, 29, 29, 1),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(15),
                margin: const EdgeInsets.only(bottom: 10),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color.fromRGBO(247, 248, 249, 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Final Remarks',
                      style: TextStyle(
                        color: Color.fromRGBO(143, 143, 143, 1),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      Tasks.first.Remarks,
                      style: const TextStyle(
                        color: Color.fromRGBO(29, 29, 29, 1),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                      ),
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
}
