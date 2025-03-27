import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:school_mentor/studentmodule/HomeWork/HomeWorkDetial.dart';
import 'package:school_mentor/studentmodule/HomeWork/StudentHomeWorkdata.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/studentmodule/calender/calender.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:school_mentor/ServerUser.dart';

class HomeWorkTab extends StatefulWidget {
  final StudentUserdata studentData;
  const HomeWorkTab({
    Key? key,
    required this.studentData,
  }) : super(key: key);

  @override
  _HomeWorkTabState createState() => _HomeWorkTabState();
}

class _HomeWorkTabState extends State<HomeWorkTab> {
  bool isLoading = true; // Track loading state
  bool isDateSelected = false;
  List<StudentHomeWorkdata> homeworkDetailData = [];
  late String dateFrom;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    dateFrom = DateFormat('yyyy-MM-dd').format(now);
    fetchHomeWorkData(dateFrom);
  }

  Future<void> fetchHomeWorkData(String date) async {
    setState(() {
      isLoading = true;
    });
    final url =
        '${ServerUser().baseUrl}/api/academic/${widget.studentData.User_id}/homework/?section=${widget.studentData.Section_id}&date=$date';
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'];

        setState(() {
          homeworkDetailData = results.map((item) {
            return StudentHomeWorkdata(
              detial: item['detail'],
              Id: item['id'],
              name: item['created_by_detail']['name'],
              subject: item['syllabus']['name'],
              date: DateFormat('yyyy-MM-dd')
                  .format(DateTime.parse(item['created_at'])),
              imageurl: item['created_by_detail']['image'],
              attachemets:item['attachemets'],
            );
          }).toList();
        });
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      print(e);
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return SizedBox(
      width: screenWidth * 0.9,
      child: Column(
        children: [
          _buildUploadContent(),
          const SizedBox(height: 10),
          isLoading
              ? const Center(
                  child: CircularProgressIndicator()) // Loading indicator
              : homeworkDetailData.isNotEmpty
                  ? _buildHomeWorkTabContent()
                  : Center(
                      child: Text(
                        "No homework for $dateFrom",
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
        ],
      ),
    );
  }

  Widget _buildUploadContent() {
    return Column(
      children: [
        Container(
          height: 52,
          width: MediaQuery.of(context).size.width * 0.9,
          margin: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color.fromRGBO(244, 245, 246, 0.7),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8.0, top: 2),
                child: Text(
                  dateFrom,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color.fromRGBO(48, 48, 49, 1),
                    height: 2,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return Dialog(
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.42,
                          child: YearlyCalendar(
                            onDateSelected: (day, month, year) {
                              setState(() {
                                dateFrom = '$year-$month-$day';
                              });
                              fetchHomeWorkData(dateFrom);
                              Navigator.of(context).pop();
                            },
                            events: const [],
                          ),
                        ),
                      );
                    },
                  );
                },
                icon: Image.asset('images/calendar.png'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildHomeWorkCard(StudentHomeWorkdata homework) {
    return Card(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(27, 25, 86, 0.06),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 61,
                      height: 61,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                          image: NetworkImage(homework.imageurl),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          homework.name,
                          style: const TextStyle(
                              fontFamily: 'Poppins',
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          homework.subject,
                          style: const TextStyle(
                              fontFamily: 'Poppins',
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          homework.date,
                          style: const TextStyle(
                              fontFamily: 'Poppins',
                              color: Colors.black,
                              fontSize: 12,
                              fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 5),
                      ],
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HomeWorkDetial(
                            studentData: widget.studentData,
                            homework: homework,
                          ),
                        ));
                  },
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(149, 134, 251, 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Center(
                        child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white,
                    )),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeWorkTabContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.only(bottom: 15),
            height: MediaQuery.of(context).size.height * 0.615,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: homeworkDetailData.length,
              itemBuilder: (context, index) {
                return buildHomeWorkCard(homeworkDetailData[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
