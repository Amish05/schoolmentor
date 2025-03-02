// ignore_for_file: camel_case_types, library_private_types_in_public_api, use_key_in_widget_constructors, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/NoticeBoard/AnnouncementBottomSheet.dart';
import 'package:school_mentor/roundButton.dart';

class NoticeBoardTabs extends StatefulWidget {
  @override
  _NoticeBoardTabsState createState() => _NoticeBoardTabsState();
}

class _NoticeBoardTabsState extends State<NoticeBoardTabs> {
  late String selectedAudience;
  late String AudienceLabel;
  late List<String> Audience;

  void _showAnnouncementBottomSheet(
      BuildContext context, String forWhom, String date, String details) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.0),
        ),
      ),
      builder: (BuildContext context) {
        return AnnouncementBottomSheet(
          forWhom: forWhom,
          date: date,
          details: details,
        );
      },
    );
  }

  final List<String> NoticeBoard_tab = [
    'Add Notice Board',
    'View Notice Board',
  ];
  int selectedIndex = 0;
  @override
  void initState() {
    super.initState();
    AudienceLabel = 'Audience';

    Audience = [
      'Students',
      'Teacher',
      'All',
    ];

    selectedAudience = Audience.first;
  }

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
            children: NoticeBoard_tab.asMap().entries.map((entry) {
              int index = entry.key;
              String NoticeBoardValue = entry.value;
              return GestureDetector(
                onTap: () => setState(() => selectedIndex = index),
                child: Container(
                  height: 59,
                  width: screenWidth * 0.4,
                  decoration: BoxDecoration(
                      color: selectedIndex == index
                          ? const Color.fromRGBO(78, 116, 249, 1)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: Text(
                      NoticeBoardValue,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          color: selectedIndex == index
                              ? Colors.white
                              : Colors.black,
                          fontWeight: FontWeight.w400,
                          fontSize: 14),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          Expanded(
            child: IndexedStack(index: selectedIndex, children: [
              _buildUploadContent(),
              _buildNoticeBoardViewContent(),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(
            height: 15,
          ),
          Container(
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDropdownField(
                  labelText: 'Audience',
                  value: selectedAudience.toString(),
                  items: Audience,
                  onChanged: (value) => setState(() {
                    selectedAudience = value!;
                    AudienceLabel = value;
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey)),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                style: const TextStyle(
                  fontFamily: 'Poppins',
                ),
                controller:
                    TextEditingController(text: "Enter Notice Topic..."),
                decoration: const InputDecoration(
                    labelText: 'Topic',
                    border: InputBorder.none,
                    labelStyle: TextStyle(
                      fontFamily: 'Poppins',
                    )),
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey)),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                style: const TextStyle(
                  fontFamily: 'Poppins',
                ),
                controller:
                    TextEditingController(text: "Enter Notice Details..."),
                decoration: const InputDecoration(
                    labelText: 'Detail',
                    border: InputBorder.none,
                    labelStyle: TextStyle(
                      fontFamily: 'Poppins',
                    )),
              ),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          RoundedButton(
              textColor: Colors.white,
              color: const Color.fromRGBO(78, 116, 249, 1),
              text: 'Publish Notice Board',
              onPressed: () {}),
          const SizedBox(
            height: 20,
          )
        ],
      ),
    );
  }

  Widget _buildNoticeBoardViewContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(
            height: 15,
          ),
          _buildNoticeList(
              onPressed: () {
                _showAnnouncementBottomSheet(
                    context, "Student", "24-05-09", "Test");
              },
              Topic: 'English',
              audience: 'Students',
              Date: '2024-05-11',
              image: 'images/silibings.png'),
          _buildNoticeList(
              onPressed: () {
                _showAnnouncementBottomSheet(
                    context, "Student", "24-05-09", "Test");
              },
              Topic: 'English',
              audience: 'Students',
              Date: '2024-05-11',
              image: 'images/silibings.png'),
          _buildNoticeList(
              onPressed: () {
                _showAnnouncementBottomSheet(
                    context, "Student", "24-05-09", "Test");
              },
              Topic: 'English',
              audience: 'Students',
              Date: '2024-05-11',
              image: 'images/silibings.png'),
          _buildNoticeList(
              onPressed: () {
                _showAnnouncementBottomSheet(
                    context, "Student", "24-05-09", "Test");
              },
              Topic: 'English',
              audience: 'Students',
              Date: '2024-05-11',
              image: 'images/silibings.png'),
          const SizedBox(
            height: 8,
          ),
        ],
      ),
    );
  }

  Widget _buildNoticeList({
    required String image,
    required String audience,
    required String Topic,
    required Date,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Container(
        padding: const EdgeInsets.only(left: 8, right: 8),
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
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
                height: 61,
                width: 61,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage(image),
                  ),
                )),
            const SizedBox(
              width: 5,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  audience,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                    color: Colors.black,
                    height: 2,
                  ),
                ),
                Text(
                  'Topic:$Topic',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Colors.black,
                    height: 2,
                  ),
                ),
                Text(
                  Date,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Colors.black,
                    height: 2,
                  ),
                ),
              ],
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.33,
              height: 59,
            ),
            GestureDetector(
              onTap: onPressed,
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
    );
  }

  Widget _buildDropdownField({
    required String labelText,
    required String value,
    required List<String> items,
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
          padding: const EdgeInsets.only(top: 8, left: 10, right: 10, bottom: 8),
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
            items: items
                .map((item) => DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(
                            fontFamily: 'Poppins', color: Colors.black),
                      ),
                    ))
                .toList(),
            onChanged: items.isNotEmpty ? onChanged : null,
          ),
        ),
      ),
    );
  }
}
