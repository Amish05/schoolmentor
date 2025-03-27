// ignore_for_file: camel_case_types, non_constant_identifier_names, prefer_typing_uninitialized_variables

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/ServerUser.dart';

class homeworkcomments extends StatefulWidget {
  final HomeWorkId;
  final StudentUserdata studentData;
  const homeworkcomments({
    Key? key,
    required this.studentData,
    required this.HomeWorkId,
  }) : super(key: key);

  @override
  State<homeworkcomments> createState() => _homeworkcommentsState();
}

class _homeworkcommentsState extends State<homeworkcomments> {
  final List<Map<String, String>> comments = [];

  final TextEditingController Comment_controller = TextEditingController();

  @override
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchHomeWorkComents(widget.HomeWorkId);
  }

  Future<void> fetchHomeWorkComents(int Id) async {
    setState(() {
      isLoading = true;
    });

    final url =
        '${ServerUser().baseUrl}/api/academic/${widget.studentData.User_id}/homework/$Id/comment/';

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

        if (results.isNotEmpty) {
          setState(() {
            comments.clear();
            for (var result in results) {
              comments.add({
                'created_at': DateFormat('hh:mm a')
                    .format(DateTime.parse(result['created_at'])),
                'text': result['text'],
              });
            }
          });
        }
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

  Future<void> WriteHomeWorkComent(int Id) async {
    setState(() {
      isLoading = true;
    });

    final url =
        '${ServerUser().baseUrl}/api/academic/${widget.studentData.User_id}/homework/$Id/comment/';

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'text': Comment_controller.text,
        }),
      );

      if (response.statusCode == 201) {
        Comment_controller.clear();
        await fetchHomeWorkComents(widget.HomeWorkId);
      } else {
        throw Exception('Failed to post comment');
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
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Home Work',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: comments.length,
                itemBuilder: (context, index) {
                  return comment(
                    commentdetial: formatComment(comments[index]['text']!),
                    time: comments[index]['created_at']!,
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: const Color.fromRGBO(244, 245, 246, 1),
                      ),
                      child: TextField(
                        controller: Comment_controller,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Type a message',
                          hintStyle: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color.fromRGBO(117, 129, 143, 1)),
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.send,
                      color: Color.fromRGBO(108, 93, 211, 1),
                    ),
                    onPressed: () {
                      if (Comment_controller.text.isNotEmpty) {
                        WriteHomeWorkComent(widget.HomeWorkId);
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String formatComment(String comment) {
    return comment.replaceAllMapped(
        RegExp(r'([,.?!])(?=\s|$)'),
        (Match match) => match.end == comment.length
            ? match.group(0)!
            : '${match.group(0)}\n');
  }

  Widget comment({
    required String commentdetial,
    required String time,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, bottom: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            // width: MediaQuery.of(context).size.width * 0.8,
            padding:
                const EdgeInsets.only(left: 12, top: 12, bottom: 12, right: 12),
            margin: const EdgeInsets.only(top: 10, bottom: 5),
            decoration: const BoxDecoration(
                color: Color.fromRGBO(229, 230, 231, 1),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                    bottomRight: Radius.circular(10))),
            child: Text(
              commentdetial,
              style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Colors.black),
            ),
          ),
          Text(
            time,
            style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: Color.fromRGBO(117, 129, 143, 1)),
          )
        ],
      ),
    );
  }
}
