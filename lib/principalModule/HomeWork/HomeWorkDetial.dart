// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:school_mentor/principalModule/HomeWork/homeWorkdetialpage.dart';

class HomeWorkDetial extends StatefulWidget {
  final List<Map<String, dynamic>> filteredHomework;
  const HomeWorkDetial({super.key, required this.filteredHomework});

  @override
  State<HomeWorkDetial> createState() => _HomeWorkDetialState();
}

class _HomeWorkDetialState extends State<HomeWorkDetial> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Homework',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: widget.filteredHomework.isEmpty
            ? _buildNoHomeworkView()
            : _buildHomeworkList(),
      ),
    );
  }

  Widget _buildNoHomeworkView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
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
    );
  }

  Widget _buildHomeworkList() {
    return ListView.builder(
      itemCount: widget.filteredHomework.length,
      itemBuilder: (context, index) {
        return buildHomeWorkCard(widget.filteredHomework[index]);
      },
    );
  }

  Widget buildHomeWorkCard(Map<String, dynamic> homework) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HomeworkDetailsPage(
              homeworkId: homework['id'].toString(),
            ),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: 61,
                height: 61,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: NetworkImage(homework['created_by_detail']['image']),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      homework['created_by_detail']['name'],
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      homework['title'],
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      homework['detail'],
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.black54,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      DateFormat('dd-MM-yyyy HH:mm')
                          .format(DateTime.parse(homework['created_at'])),
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.grey,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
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
