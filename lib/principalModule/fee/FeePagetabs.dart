// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, file_names

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:school_mentor/roundButton.dart';

class FeePagetabs extends StatefulWidget {
  const FeePagetabs({super.key});

  @override
  _FeePagetabsState createState() => _FeePagetabsState();
}

class _FeePagetabsState extends State<FeePagetabs> {
  late String selectedMonth;
  late int selectedYear;
  late String monthLabel;
  late String yearLabel;
  late List<String> months;
  late List<String> Fee_Student;

  List<Map<String, String?>> FeeStudent() {
    return [
      {
        'Due Date': '2024-01-11',
        'Previous Dues': '24,200',
        'Tuition Fee': '5,000',
        'Total Payable': '29,200',
      },
    ];
  }

  List<Map<String, String?>> FeeStudentSummary() {
    return [
      {
        'Discount': '0',
        'Paid Amount': '24,200',
        'Due Balance': '0',
        'Received By': 'images/cirlular.png',
      },
    ];
  }

  final List<String> Fee_tab = [
    'Apply',
    'Receiving',
    'Summary',
  ];
  int selectedIndex = 0;
  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    selectedMonth = DateFormat('MMMM').format(now);
    Fee_Student = [];
    selectedYear = now.year;
    monthLabel = 'Month';
    yearLabel = 'Year';

    months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    List<Map<String, String?>> Fee_Student = FeeStudent();
    List<Map<String, String?>> Fee_Student_summary = FeeStudentSummary();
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
                onTap: () => setState(() => selectedIndex = index),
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
            child: IndexedStack(index: selectedIndex, children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    _buildUploadContent(),
                    _buildFeeDetialList(
                        FatherName: 'Syed Afzal',
                        Reg_no: '245-00149',
                        Section_class: 'I-Pre',
                        StudentName: 'Noman Afzal',
                        Voucher_no: '245-V240101-1028287',
                        date: 'Jan 2024 Bill',
                        onPressed: () {}),
                    const SizedBox(
                      height: 10,
                    ),
                    _buildFee_StudentTab(studentFee: Fee_Student),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: RoundedButton(
                          textColor: Colors.white,
                          color: const Color.fromRGBO(78, 116, 249, 1),
                          text: 'Save Photo',
                          onPressed: () {}),
                    )
                  ],
                ),
              ),
              SingleChildScrollView(
                child: Column(
                  children: [
                    _buildUploadContent(),
                    _buildFeeDetialList(
                        FatherName: 'Syed Afzal',
                        Reg_no: '245-00149',
                        Section_class: 'I-Pre',
                        StudentName: 'Noman Afzal',
                        Voucher_no: '245-V240101-1028287',
                        date: 'Jan 2024 Bill',
                        onPressed: () {}),
                    const SizedBox(
                      height: 10,
                    ),
                    _buildFee_Student_SummaryTab(
                        studentFee: Fee_Student_summary),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: RoundedButton(
                          textColor: Colors.white,
                          color: const Color.fromRGBO(78, 116, 249, 1),
                          text: 'Save Photo',
                          onPressed: () {}),
                    )
                  ],
                ),
              ),
              SingleChildScrollView(
                child: Column(
                  children: [
                    _buildFeeDetialList(
                        FatherName: 'Syed Afzal',
                        Reg_no: '245-00149',
                        Section_class: 'I-Pre',
                        StudentName: 'Noman Afzal',
                        Voucher_no: '245-V240101-1028287',
                        date: 'Jan 2024 Bill',
                        onPressed: () {}),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildFee_StudentTab({
    required List<Map<String, String?>> studentFee,
  }) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16.0),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
            color: Color.fromRGBO(247, 44, 50, 0.11),
          ),
          child: const Text(
            'Due Date 2024-01-11',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: Color.fromRGBO(247, 44, 50, 1),
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(149, 134, 251, 1),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 3.0,
                blurRadius: 5.0,
              )
            ],
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Free Heads',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color.fromRGBO(255, 255, 255, 1),
                ),
              ),
              Text(
                'Amount',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color.fromRGBO(255, 255, 255, 1),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.fromLTRB(MediaQuery.of(context).size.width * 0.05,
              8, MediaQuery.of(context).size.width * 0.05, 16),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16.0),
              bottomRight: Radius.circular(16.0),
            ),
            color: Color.fromRGBO(255, 255, 255, 1),
          ),
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: studentFee.length,
            itemBuilder: (context, index) {
              final fee_map = studentFee[index];
              return Column(
                children: [
                  Row(
                    children: [
                      const Expanded(
                        flex: 2,
                        child: Padding(
                          padding: EdgeInsets.only(top: 5),
                          child: Text(
                            'Previous Dues',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Text(
                            fee_map['Previous Dues']!,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Expanded(
                        flex: 2,
                        child: Padding(
                          padding: EdgeInsets.only(top: 5),
                          child: Text(
                            'Tuition Fee',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Text(
                            fee_map['Tuition Fee']!,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Expanded(
                        flex: 2,
                        child: Padding(
                          padding: EdgeInsets.only(top: 5),
                          child: Text(
                            'Total Payable',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Text(
                            fee_map['Total Payable']!,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFee_Student_SummaryTab({
    required List<Map<String, String?>> studentFee,
  }) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16.0),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
            color: Color.fromRGBO(247, 44, 50, 0.11),
          ),
          child: const Text(
            'In Challan of January - 2024',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: Color.fromRGBO(247, 44, 50, 1),
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(149, 134, 251, 1),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 3.0,
                blurRadius: 5.0,
              )
            ],
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Free Heads',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color.fromRGBO(255, 255, 255, 1),
                ),
              ),
              Text(
                'Amount',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Color.fromRGBO(255, 255, 255, 1),
                ),
              ),
            ],
          ),
        ),
        Container(
          // padding: EdgeInsets.fromLTRB(MediaQuery.of(context).size.width * 0.05,
          //     8, MediaQuery.of(context).size.width * 0.05, 16),

          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16.0),
              bottomRight: Radius.circular(16.0),
            ),
            color: Color.fromRGBO(255, 255, 255, 1),
          ),
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: studentFee.length,
            itemBuilder: (context, index) {
              final fee_map = studentFee[index];
              return Column(
                children: [
                  Row(
                    children: [
                      const Expanded(
                        flex: 2,
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: 10, bottom: 10, left: 10, right: 10),
                          child: Text(
                            'Discount',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 10, bottom: 10, left: 10, right: 30),
                          child: Text(
                            fee_map['Discount']!,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(149, 134, 251, 1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 3.0,
                          blurRadius: 5.0,
                        )
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Paid Amount',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Color.fromRGBO(255, 255, 255, 1),
                          ),
                        ),
                        Text(
                          fee_map['Paid Amount']!,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Color.fromRGBO(255, 255, 255, 1),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      const Expanded(
                        flex: 2,
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: 10, bottom: 10, left: 10, right: 10),
                          child: Text(
                            'Due Balance',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 10, bottom: 10, left: 10, right: 30),
                          child: Text(
                            fee_map['Due Balance']!,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Expanded(
                        flex: 2,
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: 10, bottom: 10, left: 10, right: 10),
                          child: Text(
                            'Received By',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(91, 76, 65, 1),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        // flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 10, bottom: 10, left: 40),
                          child: CircleAvatar(
                            child: Image.asset(fee_map['Received By']!),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildUploadContent() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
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
              children: [
                _buildDropdownField(
                  labelTitel: 'Month',
                  labelText: monthLabel,
                  value: selectedMonth,
                  items: months
                      .asMap()
                      .entries
                      .where((entry) {
                        final now = DateTime.now();
                        final currentYear = now.year;
                        final currentMonth = now.month;
                        return (selectedYear < currentYear ||
                            entry.key + 1 <= currentMonth);
                      })
                      .map((entry) => DropdownMenuItem<String>(
                            value: entry.value,
                            child: Text(
                              entry.value,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ))
                      .toList(),
                  onChanged: (value) => setState(() {
                    selectedMonth = value!;
                    monthLabel = value;
                  }),
                ),
                _buildDropdownField(
                  labelTitel: 'Year',
                  labelText: yearLabel,
                  value: selectedYear.toString(),
                  items:
                      List.generate(6, (index) => DateTime.now().year - index)
                          .map((year) => DropdownMenuItem<String>(
                                value: year.toString(),
                                child: Text(
                                  year.toString(),
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ))
                          .toList(),
                  onChanged: (value) => setState(() {
                    selectedYear = int.parse(value!);
                    yearLabel = value;
                    // Update months list based on selected year
                    updateMonthsList(selectedYear);
                  }),
                ),
                const SizedBox(height: 20.0),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 15.0, right: 15, bottom: 15),
                  child: RoundedButton(
                      textColor: Colors.black,
                      color: Colors.white,
                      text: 'Load Data',
                      onPressed: () {
                        print('Load Data');
                      }),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String labelTitel,
    required String labelText,
    required String value,
    required List<DropdownMenuItem<String>> items,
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
          padding:
              const EdgeInsets.only(top: 8, left: 10, right: 10, bottom: 8),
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
            items: items,
            onChanged: items.isNotEmpty ? onChanged : null,
          ),
        ),
      ),
    );
  }

  void updateMonthsList(int year) {
    final now = DateTime.now();
    final currentYear = now.year;
    final currentMonth = now.month;
    setState(() {
      if (year == currentYear) {
        months = List<String>.generate(currentMonth, (index) {
          return DateFormat('MMMM').format(DateTime(currentYear, index + 1));
        });
      } else {
        months = List<String>.generate(12, (index) {
          return DateFormat('MMMM').format(DateTime(year, index + 1));
        });
      }
    });
  }

  Widget _buildFeeDetialList({
    required VoidCallback onPressed,
    required String Voucher_no,
    required String Reg_no,
    required String StudentName,
    required String FatherName,
    required String Section_class,
    required String date,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color.fromARGB(255, 247, 248, 249),
          // boxShadow: [
          //   BoxShadow(
          //     color: Colors.grey.withOpacity(0.2),
          //     spreadRadius: 5,
          //     blurRadius: 20,
          //     offset: const Offset(0, 2),
          //   ),
          // ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              date,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: Colors.black,
                height: 2,
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromARGB(255, 247, 248, 249),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 5,
                    blurRadius: 20,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Text(
                      //   date,
                      //   style: const TextStyle(
                      //     fontFamily: 'Poppins',
                      //     fontWeight: FontWeight.w400,
                      //     fontSize: 14,
                      //     color: Colors.black,
                      //     height: 2,
                      //   ),
                      // ),
                      Text(
                        'Voucher Number',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                      Text(
                        'Registration Number',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                      Text(
                        'Student Name',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                      Text(
                        'Father Name',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                      Text(
                        'Class/Section',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black,
                          height: 2,
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          Voucher_no,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w200,
                            fontSize: 12,
                            color: Colors.black,
                            height: 2,
                          ),
                        ),
                        Text(
                          Reg_no,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.black,
                            height: 2,
                          ),
                        ),
                        Text(
                          StudentName,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.black,
                            height: 2,
                          ),
                        ),
                        Text(
                          FatherName,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.black,
                            height: 2,
                          ),
                        ),
                        Text(
                          Section_class,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.black,
                            height: 2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
