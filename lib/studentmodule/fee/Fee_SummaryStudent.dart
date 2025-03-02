// ignore_for_file: library_private_types_in_public_api, non_constant_identifier_names, file_names

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/ServerUser.dart';

class FeeStudentSummary extends StatefulWidget {
  final StudentUserdata studentData;
  const FeeStudentSummary({
    Key? key,
    required this.studentData,
  }) : super(key: key);

  @override
  _FeeStudentSummaryState createState() => _FeeStudentSummaryState();
}

class _FeeStudentSummaryState extends State<FeeStudentSummary> {
  late int selectedMonth;
  late int selectedYear;
  late String monthLabel;
  late String yearLabel;
  late List<String> months;
  late String challanId;
  late List<Map<String, dynamic>> FeeStudent_Summary = [];

  String calculateAdjustedFee(Map<String, dynamic> studentFee) {
    final currentFee = studentFee['current_fee'] ?? 0.0;

    final tutionFeeStructure = studentFee['fee_structures'].firstWhere(
      (feeStructure) => feeStructure['name'] == 'Tution fee',
      orElse: () => null,
    );

    final tutionFeeAmount =
        tutionFeeStructure != null ? tutionFeeStructure['amount'] : 0.0;

    return (currentFee - tutionFeeAmount).toString();
  }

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
          challanId = data['results'][0]['id'].toString();
        } else {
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
        FeeStudent_Summary = data['results'] != null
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
    monthLabel = 'Month';
    yearLabel = 'Year';
    challanId = '';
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
          if (FeeStudent_Summary.isNotEmpty) ...[
            _buildFeeDetialList(
                Paid: FeeStudent_Summary[0]['amount_paid'].toString(),
                New_Fee: FeeStudent_Summary[0]['payable_amount'].toString(),
                Total_Fee: FeeStudent_Summary[0]['payable_amount'].toString(),
                Discount: FeeStudent_Summary[0]['discount'].toString(),
                Pending: FeeStudent_Summary[0]['previous_dues'].toString(),
                onPressed: () {}),
            const SizedBox(
              height: 10,
            ),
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
    required String Pending,
    required String New_Fee,
    required String Discount,
    required String Paid,
    required String Total_Fee,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, left: 16, right: 16),
      child: Container(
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
                  'Pending',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Colors.black,
                    height: 2,
                  ),
                ),
                Text(
                  'New Fee',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Colors.black,
                    height: 2,
                  ),
                ),
                Text(
                  'Discount',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Colors.black,
                    height: 2,
                  ),
                ),
                Text(
                  'Paid',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Colors.black,
                    height: 2,
                  ),
                ),
                Text(
                  'Total Fee',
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
                    Pending,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w200,
                      fontSize: 12,
                      color: Colors.black,
                      height: 2,
                    ),
                  ),
                  Text(
                    New_Fee,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.black,
                      height: 2,
                    ),
                  ),
                  Text(
                    Discount,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.black,
                      height: 2,
                    ),
                  ),
                  Text(
                    Paid,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.black,
                      height: 2,
                    ),
                  ),
                  Text(
                    Total_Fee,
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
    );
  }
}
