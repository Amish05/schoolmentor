// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, file_names, prefer_typing_uninitialized_variables, use_super_parameters
import 'package:flutter/material.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/studentmodule/fee/Fee_ApplyStudent.dart';
import 'package:school_mentor/studentmodule/fee/Fee_ReceivingStudent.dart';
import 'package:school_mentor/studentmodule/fee/Fee_SummaryStudent.dart';

class FeePagetabs extends StatefulWidget {
  final StudentUserdata studentData;
  const FeePagetabs({
    Key? key,
    required this.studentData,

  }) : super(key: key);

  @override
  _FeePagetabsState createState() => _FeePagetabsState();
}

class _FeePagetabsState extends State<FeePagetabs>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> Fee_tab = ['Apply', 'Receiving', 'Summary'];

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: Fee_tab.length, vsync: this);
    _tabController.addListener(() {
      setState(() {
        selectedIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return SizedBox(
      width: screenWidth * 0.9,
      height: screenHeight * 0.72,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: Fee_tab.asMap().entries.map((entry) {
              int index = entry.key;
              String syllabusValue = entry.value;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                    _tabController.animateTo(index);
                  });
                },
                child: Column(
                  children: [
                    Text(
                      syllabusValue,
                      style: TextStyle(
                          color: selectedIndex == index
                              ? Colors.blue
                              : const Color.fromARGB(255, 117, 129, 143),
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Container(
                      height: 2,
                      width: screenWidth * 0.3,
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
            child: TabBarView(
              controller: _tabController,
              children: [
                FeeStudentApply(
              studentData: widget.studentData,
                ),
                feeReceivingStudent(
              studentData: widget.studentData,
                ),
                FeeStudentSummary(
                 studentData: widget.studentData,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
