// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, file_names, constant_identifier_names, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/task/TaskDataList.dart';
import 'package:school_mentor/principalModule/task/TaskDetial.dart';

class TaskHometabs extends StatefulWidget {
  const TaskHometabs({super.key});

  @override
  _TaskHometabsState createState() => _TaskHometabsState();
}

class _TaskHometabsState extends State<TaskHometabs> {
  final PageController _pageController = PageController();

  final List<String> Tasks_tab = [
    'Incomplete',
    'Complete',
  ];
  int selectedIndex = 0;

  final List<TaskData> completeTasks = [
    TaskData(
        name: 'Noman Afzal', dateOfTask: '2024-04-25', Status: 'Completed'),
    TaskData(
        name: 'Noman Afzal', dateOfTask: '2024-04-25', Status: 'Completed'),
    TaskData(
        name: 'Noman Afzal', dateOfTask: '2024-04-25', Status: 'Completed'),
  ];
  final List<TaskData> IncompleteTasks = [];

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Container(
      padding: const EdgeInsets.only(top: 8),
      width: screenWidth * 0.9,
      height: screenHeight * 0.72,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: Tasks_tab.asMap().entries.map((entry) {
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
                  IncompleteTasks.isEmpty
                      ? _buildEmptyPlaceholder()
                      : SingleChildScrollView(
                          child: Column(
                            children: IncompleteTasks.map((Task) {
                              return _buildTaskhistory(
                                  Task.name, Task.dateOfTask, Task.Status);
                            }).toList(),
                          ),
                        ),
                  completeTasks.isEmpty
                      ? _buildEmptyPlaceholder()
                      : SingleChildScrollView(
                          child: Column(
                            children: completeTasks.map((Task) {
                              return _buildTaskhistory(
                                  Task.name, Task.dateOfTask, Task.Status);
                            }).toList(),
                          ),
                        ),
                ]),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyPlaceholder() {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset('images/clipboard-close.png'),
            const Text('Woops',
                style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.black)),
            const Text('History Not Found',
                style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskhistory(
    String name,
    String DateOfTask,
    String status,
  ) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(
            left: 10,
            right: 10,
            top: 10,
          ),
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: Color.fromRGBO(93, 216, 208, 0.14),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Text(
                'Assign By: ',
                style: TextStyle(
                  color: Color.fromARGB(255, 93, 216, 208),
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
              Text(
                name,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                  color: Color.fromRGBO(93, 216, 208, 1),
                  height: 2,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.only(left: 10, right: 10),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16.0),
                bottomRight: Radius.circular(16.0),
              ),
              color: Color.fromRGBO(147, 147, 147, 0.04)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status: $status',
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: Color.fromRGBO(1, 4, 13, 1),
                      height: 2,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'Deadline: $DateOfTask',
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: Color.fromRGBO(255, 89, 89, 1),
                      height: 2,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TaskDetail(),
                      ));
                },
                child: Container(
                  decoration: BoxDecoration(
                      color: const Color.fromRGBO(149, 134, 251, 1),
                      borderRadius: BorderRadius.circular(5)),
                  child: const Icon(
                    Icons.keyboard_arrow_right_rounded,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
