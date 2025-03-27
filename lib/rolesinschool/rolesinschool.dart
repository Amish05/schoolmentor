// ignore_for_file: prefer_typing_uninitialized_variables, non_constant_identifier_names

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/home/HomePrincipal.dart';
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/teacherModule/home/HomeTeacher.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/studentmodule/home/HomeStudent.dart';
import 'package:school_mentor/rolesinschool/rolesinschoolcard.dart';
import 'package:http/http.dart' as http;

class RolesInSchoolScreen extends StatefulWidget {
  const RolesInSchoolScreen({
    Key? key,
  }) : super(key: key);

  @override
  State<RolesInSchoolScreen> createState() => _RolesInSchoolScreenState();
}

class _RolesInSchoolScreenState extends State<RolesInSchoolScreen> {
  List<Map<String, dynamic>> schoolList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPermissions();
  }

  Future<void> fetchPermissions() async {
    final url = '${ServerUser().baseUrl}/api/account/members/?plateform=App';
    final response = await http.get(Uri.parse(url), headers: {
      'Authorization': 'Bearer ${ServerUser().userToken}',
    });

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      setState(() {
        schoolList = List<Map<String, dynamic>>.from(data['results']);

        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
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
          body: isLoading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Roles",
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const TutorialButton(),
                      const SizedBox(height: 10),
                      ...schoolList.map((school) {
                        final user = school['user'];
                        final roleName;
                        Widget card;
                        if (school['member_of'] == 'School') {
                          roleName = 'Principal';
                          card = RolesInSchoolcard(
                            imagePath: school['logo'],
                            title: user['name'] ?? 'N/A',
                            rolename: roleName,
                            contact: ServerUser().phoneNo,
                            schoolname: school['school']['name'] ?? 'N/A',
                            onPressed: () {
                              Navigator.pop(context);
                              ServerUser().updateUserId(
                                id: school['id'].toString(),
                              );

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const Homeprincipal(),
                                ),
                              );
                            },
                          );
                        } else if (school['member_of'] == 'Staff') {
                          roleName = 'Teacher';
                          card = RolesInSchoolcard(
                            imagePath: school['logo'] ?? 'images/logo.png',
                            title: user['name'] ?? 'N/A',
                            rolename: roleName,
                            contact: ServerUser().phoneNo,
                            schoolname: school['school']['name'] ?? 'N/A',
                            onPressed: () {
                              Navigator.pop(context);
                              ServerUser().updateUserId(
                                id: school['id'].toString(),
                              );
                              ServerUser().updateUseridfromMember(
                                idfromMember: school['staff']['id'].toString(),
                              );
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const HomeTeacher(),
                                ),
                              );
                            },
                          );
                        } else {
                          roleName = 'Student';
                          final student =
                              school['student'] ?? {}; // Ensure it's not null
                          String firstName = student['first_name'] ?? 'Unknown';
                          String lastName = student['last_name'] ?? 'User';

                          StudentUserdata studentData = StudentUserdata(
                            Section_id: 'N/A',
                            name: '$firstName $lastName', // Safe concatenation
                            email: user['email'] ?? 'N/A',
                            User_Token: ServerUser().userToken,
                            imageurl: school['logo'] ?? '',
                            User_id: school['id'].toString(),
                            phoneNo: student['phone'] ?? 'N/A',
                            Class: 'Class Not Specified',
                          );

                          card = RolesInSchoolcard(
                            imagePath: school['logo'],
                            title: studentData.name,
                            rolename: roleName,
                            contact: studentData.phoneNo,
                            schoolname: school['school']['name'] ?? 'N/A',
                            onPressed: () {
                              ServerUser().updateUserId(
                                id: school['id'].toString(),
                              );
                               ServerUser().updateUseridfromMember(
                                idfromMember: school['student']['id'].toString(),
                              );
                              Navigator.pop(context);

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeStudent(
                                    studentData: studentData,
                                  ),
                                ),
                              );
                            },
                          );
                        }
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: card,
                        );
                      }).toList(),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
