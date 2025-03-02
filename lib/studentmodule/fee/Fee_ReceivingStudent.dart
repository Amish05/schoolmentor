// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, file_names

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/studentmodule/fee/downloadChallan.dart';
import 'package:school_mentor/ServerUser.dart';

class feeReceivingStudent extends StatefulWidget {
  final StudentUserdata studentData;
  const feeReceivingStudent({
    Key? key,
    required this.studentData,
  }) : super(key: key);

  @override
  _feeReceivingStudentState createState() => _feeReceivingStudentState();
}

class _feeReceivingStudentState extends State<feeReceivingStudent> {
  late int selectedMonth;
  late int selectedYear;
  late String monthLabel;
  late String yearLabel;
  late List<String> months;
  late String challanId;
  late List<Map<String, dynamic>> FeeStudentSummary = [];
  late List<Map<String, dynamic>> Fee_Student = [];

  void fetchSummaryFee() async {
    final response = await http.get(
      Uri.parse(
          '${ServerUser().baseUrl}/api/fee/${widget.studentData.User_id}/challan/?month=$selectedYear-${selectedMonth + 1}-12&section=${widget.studentData.Section_id}'),
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
      },
    );

    if (response.statusCode == 200) {
      setState(() {
        final data = json.decode(response.body);
        if (data['results'] != null && data['results'].isNotEmpty) {
          Fee_Student = List<Map<String, dynamic>>.from(data['results']);
          challanId = data['results'][0]['id'].toString();
        } else {
          Fee_Student = [];
          challanId = '';
        }
      });
    } else {}
  }

  void fetchReceivingFee() async {
    final response = await http.get(
      Uri.parse(
          '${ServerUser().baseUrl}/api/fee/${widget.studentData.User_id}/receiving/?section=${widget.studentData.Section_id}&id=$challanId'),
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
      },
    );

    if (response.statusCode == 200) {
      setState(() {
        final data = json.decode(response.body);
        FeeStudentSummary = data['results'] != null
            ? List<Map<String, dynamic>>.from(data['results'])
            : [];
      });
    } else {}
  }

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    selectedMonth = DateTime.now().month - 1;
    selectedYear = now.year;
    challanId = '';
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
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildUploadContent(),
          if (Fee_Student.isNotEmpty) ...[
            _buildFeeDetialList(
                FatherName: Fee_Student[0]['student']?['father_name'] ?? 'Null',
                Reg_no:
                    Fee_Student[0]['student']?['registration_number'] ?? 'Null',
                Section_class: widget.studentData.Class ?? '',
                StudentName: (Fee_Student[0]['student']?['first_name'] +
                        " " +
                        Fee_Student[0]['student']?['last_name']) ??
                    'Unknown',
                Voucher_no: Fee_Student[0]['challan_number'] ?? 'Unknown',
                date: '${months[selectedMonth]} $selectedYear Bill',
                onPressed: () {}),
            const SizedBox(
              height: 10,
            ),
            _buildFee_Student_SummaryTab(studentFee: FeeStudentSummary),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: RoundedButton(
                  textColor: Colors.white,
                  color: const Color.fromRGBO(78, 116, 249, 1),
                  text: 'Save Photo',
                  onPressed: () async {
                    String? filePath = await downloadAndSavePDF(
                        (Fee_Student[0]['student']?['first_name'] +
                            " " +
                            Fee_Student[0]['student']?['last_name'] +
                            " fee Challan ${months[selectedMonth]}"),
                        Fee_Student[0]['id'].toString(),
                        widget.studentData.User_id.toString(),
                        widget.studentData.User_Token);
                    if (filePath != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('challan Downloaded: $filePath'),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content:
                              Text('Download failed or permission denied.'),
                        ),
                      );
                    }
                  }),
            )
          ] else ...[
            const Center(
              child: Text(
                'No data found',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color.fromRGBO(91, 76, 65, 1),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFee_Student_SummaryTab({
    required List<Map<String, dynamic>> studentFee,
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
          child: Text(
            'In Challan of ${months[selectedMonth]} - $selectedYear',
            style: const TextStyle(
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
                              top: 10, bottom: 10, left: 10, right: 20),
                          child: Text(
                            FeeStudentSummary[0]['discount'].toString(),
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
                          FeeStudentSummary[0]['amount_paid'].toString(),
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
                              top: 10, bottom: 10, left: 10, right: 10),
                          child: Text(
                            FeeStudentSummary[0]['previous_dues'].toString(),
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
                              top: 10, bottom: 10, left: 10, right: 10),
                          child: Text(
                            FeeStudentSummary[0]['recieved_by'] != null
                                ? FeeStudentSummary[0]['recieved_by']['name'] ??
                                    ' '
                                : ' ',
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
                  labelText: months[selectedMonth],
                  value: selectedMonth.toString(),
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
                            value: entry.key.toString(),
                            child: Text(
                              entry.value,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ))
                      .toList(),
                  onChanged: (value) => setState(() {
                    selectedMonth = int.parse(value!);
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
                        fetchSummaryFee();
                        fetchReceivingFee();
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
