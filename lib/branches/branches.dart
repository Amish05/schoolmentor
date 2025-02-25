// ignore_for_file: non_constant_identifier_names, prefer_typing_uninitialized_variables

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/branches/branchescard.dart';
import 'package:school_mentor/rolesinschool/rolesinschool.dart';

class BranchesScreen extends StatefulWidget {
  const BranchesScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<BranchesScreen> createState() => _BranchesScreenState();
}

class _BranchesScreenState extends State<BranchesScreen> {
  List<Map<String, dynamic>> schoolList = [];
  @override
  void initState() {
    super.initState();
    Schoollist(ServerUser().userToken);
  }

  Future<void> Schoollist(String accessToken) async {
    {
      final Uri apiUrl = Uri.parse(
          '${ServerUser().baseUrl}/api/account/members/?plateform=App');
      final response = await http.get(
        apiUrl,
        headers: {
          'Authorization': 'Bearer ${ServerUser().userToken}',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic>? responseData = json.decode(response.body);
        setState(() {
          schoolList =
              List<Map<String, dynamic>>.from(responseData?['results']);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          body: SingleChildScrollView(
            // padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 15.0),
                  child: Text(
                    "Branches",
                    style: TextStyle(
                      color: Colors.black,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: TutorialButton(),
                ),
                for (var school in schoolList)
                  ImageTextButtonCard(
                    imagePath: school['logo'] ?? 'images/logo.png',
                    title: school['school']['name'].toString(),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const RolesInSchoolScreen(
                                  // schoolList: schoolList,
                                  )));
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
