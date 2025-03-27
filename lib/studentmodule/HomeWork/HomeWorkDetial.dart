// ignore_for_file: camel_case_types

import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:school_mentor/studentmodule/HomeWork/StudentHomeWorkdata.dart';
import 'package:school_mentor/studentmodule/HomeWork/homeworkcomments.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/studentmodule/esential/CommentButtonwithnotification.dart';
// import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/ServerUser.dart';

class HomeWorkDetial extends StatefulWidget {
  final StudentHomeWorkdata homework;
  final StudentUserdata studentData;
  const HomeWorkDetial(
      {Key? key, required this.studentData, required this.homework})
      : super(key: key);

  @override
  State<HomeWorkDetial> createState() => _HomeWorkDetialState();
}

class _HomeWorkDetialState extends State<HomeWorkDetial> {
  bool isLoading = true;
  String lastCommentText = '';
  String lastCommentTime = '';
  String lastCommentUserName = '';
  String lastCommentUserImage = '';
  String TotalComments = '';
  @override
  void initState() {
    super.initState();

    fetchHomeWorkComents(widget.homework.Id);
  }

  Future<void> _downloadFile(String url, String filename) async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final directory = await getExternalStorageDirectory();
        if (directory != null) {
          final filePath =
              '${directory.path.split('Android')[0]}Download/$filename';
          final file = File(filePath);
          await file.writeAsBytes(response.bodyBytes);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('File downloaded: $filePath')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Unable to access storage')),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to download file')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error downloading file: $e')),
      );
    }
  }

  Future<void> fetchHomeWorkComents(int Id) async {
    setState(() {
      isLoading = true;
    });
    final url =
        '${ServerUser().baseUrl}/api/academic/${widget.studentData.User_id}/homework/${Id.toString()}/comment/';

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
          final lastComment = results.last;
          setState(() {
            TotalComments = results.length.toString();
            lastCommentText = lastComment['text'];
            lastCommentTime = DateFormat('hh:mm a').format(
              DateTime.parse(lastComment['created_at']),
            );
            lastCommentUserName = lastComment['created_by_detail']['name'];
            lastCommentUserImage = lastComment['created_by_detail']['image'];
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
            assigmentDetial(),
          ],
        ),
      ),
    );
  }

  Widget assigmentDetial() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          margin:
              const EdgeInsets.only(top: 10, bottom: 10, left: 16, right: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 61,
                    height: 61,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: DecorationImage(
                        image: NetworkImage(widget.homework.imageurl),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Assigned by',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            color: Color.fromRGBO(117, 129, 143, 1),
                            fontSize: 12,
                            fontWeight: FontWeight.w400),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        widget.homework.name,
                        style: const TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        widget.homework.date,
                        style: const TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.w400),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(
                height: 8,
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.only(
                  top: 10,
                  bottom: 10,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color.fromRGBO(247, 248, 249, 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Topic',
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 10,
                          color: Color.fromRGBO(143, 143, 143, 1)),
                    ),
                    Text(
                      widget.homework.subject,
                      style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.black),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.only(top: 10, bottom: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color.fromRGBO(247, 248, 249, 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Details',
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 10,
                          color: Color.fromRGBO(143, 143, 143, 1)),
                    ),
                    Text(
                      widget.homework.detial,
                      style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          color: Colors.black),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: _buildAttachmentsSection(),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: const Color.fromRGBO(27, 25, 86, 0.1),
                borderRadius: BorderRadius.circular(16)),
            child: Container(
              padding: const EdgeInsets.only(
                  top: 15, bottom: 15, left: 16, right: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                // color: const Color.fromRGBO(149, 134, 251, 1),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.fromRGBO(135, 148, 251, 1),
                    Color.fromRGBO(169, 138, 231, 1),
                  ],
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(lastCommentUserImage),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        lastCommentUserName,
                        style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                            color: Colors.white),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.6,
                          padding: const EdgeInsets.all(15),
                          margin: const EdgeInsets.only(top: 10, bottom: 5),
                          decoration: const BoxDecoration(
                              color: Color.fromRGBO(244, 245, 246, 0.41),
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(16),
                                  topRight: Radius.circular(16),
                                  bottomRight: Radius.circular(10))),
                          child: Center(
                            child: Text(
                              lastCommentText,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                                color: Colors.black,
                              ),
                              overflow: TextOverflow
                                  .ellipsis, // Add this to truncate with ellipsis
                              maxLines: 1, // Limits the text to a single line
                            ),
                          ),
                        ),
                        Text(
                          lastCommentTime,
                          style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Colors.white),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CommentButtonwithnotification(
                    label: 'Comment',
                    count: TotalComments,
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => homeworkcomments(
                              HomeWorkId: widget.homework.Id,
                              studentData: widget.studentData,
                            ),
                          ));
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 8,
        ),
      ],
    );
  }

  Widget _buildAttachmentsSection() {
    if (widget.homework.attachemets == null ||
        widget.homework.attachemets.isEmpty) {
      return const SizedBox();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Attachments',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...widget.homework.attachemets.asMap().entries.map<Widget>((entry) {
          int index = entry.key + 1;
          var attachment = entry.value;
          return Card(
            child: ListTile(
              title: Text('Attachment $index'),
              trailing: IconButton(
                icon: const Icon(Icons.download,
                    color: Color.fromARGB(255, 76, 137, 175)),
                onPressed: () => _downloadFile(
                    attachment['file'], 'attachment_${attachment['id']}.png'),
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}
