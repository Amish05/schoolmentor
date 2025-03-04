// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/principalModule/role/selectrolecard.dart';
import 'package:school_mentor/ServerUser.dart';

class SelectRole extends StatefulWidget {
  final String accessToken;
  final dynamic user_id;

  const SelectRole({Key? key, required this.accessToken, required this.user_id})
      : super(key: key);

  @override
  State<SelectRole> createState() => _SelectRoleState();
}

class _SelectRoleState extends State<SelectRole> {
  List<String> permissions = [];

  @override
  void initState() {
    super.initState();
    // getUserInfo(widget.accessToken);
  }

  Future<void> getUserInfo(String accessToken) async {
    final userId = widget.user_id;
    final Uri apiUrl = Uri.parse(
        '${ServerUser().baseUrl}/api/account/$userId/user/permission/');
    final response = await http.post(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      setState(() {
        permissions = List<String>.from(data['permission']);
      });
    } else {
      print('Failed to fetch user information');
    }
  }

  int selectedCardIndex = 1;
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double spacebetweenbutton = height * 0.4;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Please Select your Role",
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Discuss current progress, address challenges, and align on next steps for the final year project.",
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 60),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SelectRoleCard(
                    imagePath: 'images/teacher.png',
                    title: 'Teacher',
                    selected: selectedCardIndex == 0,
                    onPressed: () {
                      setState(() {
                        selectedCardIndex = 0;
                      });
                    },
                  ),
                  SelectRoleCard(
                    imagePath: 'images/Principal.png',
                    title: 'Principal',
                    selected: selectedCardIndex == 1,
                    onPressed: () {
                      setState(() {
                        selectedCardIndex = 1;
                      });
                    },
                  ),
                  SelectRoleCard(
                    imagePath: 'images/parents.png',
                    title: 'Parents',
                    selected: selectedCardIndex == 2,
                    onPressed: () {
                      setState(() {
                        selectedCardIndex = 2;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(
                height: spacebetweenbutton,
              ),
              RoundedButton(
                textColor: Colors.white,
                color: const Color.fromARGB(255, 78, 116, 249),
                text: 'Get Membership',
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
