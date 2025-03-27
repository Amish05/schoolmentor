// ignore_for_file: prefer_typing_uninitialized_variables, non_constant_identifier_names

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/etube/etube-main.dart';
import 'package:school_mentor/studentmodule/Notification/notification.dart';
import 'package:school_mentor/studentmodule/StudentuserData.dart';
import 'package:school_mentor/studentmodule/chats/chathome.dart';
// import 'package:school_mentor/studentmodule/esential/testpage.dart';
import 'package:school_mentor/studentmodule/home/homepage.dart';
import 'package:school_mentor/studentmodule/home/profile.dart';
import 'package:school_mentor/studentmodule/home/settings.dart';
import 'package:school_mentor/otp/forgotpass.dart';

class HomeStudent extends StatefulWidget {
  final StudentUserdata studentData;
  const HomeStudent({
    Key? key,
    required this.studentData,
  }) : super(key: key);

  @override
  State<HomeStudent> createState() => _HomeState();
}

class _HomeState extends State<HomeStudent> {
  int _selectedIndex = 0;
  late PageController _pageController;
  late int school_id_count = 0;
  late Map<String, dynamic> school_detail_home = {};

  @override
  void initState() {
    super.initState();
    _initializeData();
    _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _initializeData() async {
    // await get_user_id(ServerUser().userToken);
    await get_school_detail_home(
        widget.studentData.User_Token, widget.studentData.User_id);
    await fetchSections();
    await fetchclassName();
    setState(() {});
  }

  Future<void> fetchSections() async {
    final Uri apiUrl = Uri.parse(
        '${ServerUser().baseUrl}/api/launchsetup/${widget.studentData.User_id}/student/');
    final response = await http.get(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        widget.studentData.Section_id = data[0]['section']['id'].toString();
      });
    }
  }

  Future<void> fetchclassName() async {
    final Uri apiUrl = Uri.parse(
        '${ServerUser().baseUrl}/api/launchsetup/${widget.studentData.User_id}/class/${widget.studentData.Section_id}/');
    final response = await http.get(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        widget.studentData.Class = data['name'];
      });
    }
  }

  Future<void> get_school_detail_home(String accessToken, final userId) async {
    final Uri apiUrl =
        Uri.parse('${ServerUser().baseUrl}/api/launchsetup/$userId/school/');
    final response = await http.get(
      apiUrl,
      headers: {
        'Authorization': 'Bearer ${ServerUser().userToken}',
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic>? responseData = json.decode(response.body);
      if (responseData != null && responseData.containsKey('results')) {
        final List<dynamic> results = responseData['results'];
        if (results.isNotEmpty) {
          final Map<String, dynamic> schoolDetail = results[0];
          setState(() {
            school_detail_home = schoolDetail;
          });
        } else {
          print('No school details found in the response');
        }
      } else {
        print('Invalid response format or missing data');
      }
    } else {
      print('Failed to fetch school details student');
    }
  }

  // Future<void> get_user_id(String accessToken) async {
  //   final Uri apiUrl = Uri.parse('${ServerUser().baseUrl}/api/account/members/');
  //   final response = await http.get(
  //     apiUrl,
  //     headers: {
  //       'Authorization': 'Bearer ${ServerUser().userToken}',
  //     },
  //   );

  //   if (response.statusCode == 200) {
  //     final Map<String, dynamic>? responseData = json.decode(response.body);
  //     if (responseData != null && responseData.containsKey('results')) {
  //       final List<dynamic> results = responseData['results'];
  //       if (results.isNotEmpty) {
  //         final Map<String, dynamic> schoolDetail = results[0];
  //         print(response.body);
  //         setState(() {
  //           school_id_count = schoolDetail['id'];
  //         });
  //       } else {
  //         print('No school details found in the response');
  //       }
  //     } else {
  //       print('Invalid response format or missing data');
  //     }
  //   } else {
  //     print('Failed to fetch school details');
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    if (school_detail_home.isEmpty) {
      return const SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    } else {
      return SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          extendBodyBehindAppBar: true,
          drawer: Drawer(
            width: screenWidth * 0.6,
            child: ListView(
              children: <Widget>[
                SizedBox(
                  height: screenHeight * 0.12,
                  child: DrawerHeader(
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 149, 134, 251),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          school_detail_home['name'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                          ),
                        ),
                        Text(
                          school_detail_home['email'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.account_circle),
                  title: const Text('Profile'),
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProfilePage(
                            screenHeight: screenHeight,
                            screenWidth: screenWidth,
                            userData: school_detail_home,
                          ),
                        ));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.password_rounded),
                  title: const Text('Change Password'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ForgotPassScreen()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text('Settings'),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const SettingPage()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.password_rounded),
                  title: const Text('Logout'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
          body: CustomScrollView(
            slivers: <Widget>[
              if (_selectedIndex ==
                  0) // Show SliverAppBar only for "School" tab
                SliverAppBar(
                  backgroundColor: Colors.transparent,
                  centerTitle: true,
                  leading: Builder(builder: (context) {
                    return GestureDetector(
                      onTap: () => Scaffold.of(context).openDrawer(),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(
                          'images/lightsetting.png',
                          width: 30,
                          height: 30,
                        ),
                      ),
                    );
                  }),
                  title: Text(
                    school_detail_home['name'] ?? 'Unknown',
                    style: const TextStyle(
                      color: Colors.black,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                  elevation: 0.0,
                  floating: true,
                  pinned: true,
                  snap: true,
                ),
              SliverFillRemaining(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  children: [
                    HomePage(
                      studentData: widget.studentData,
                    ),
                  const  ETUBE(
                      
                    ),
                 const   NotificationsScreen(),
                 const   ChatScreen(),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: ImageIcon(
                  const AssetImage('images/homedull.png'),
                  color: _selectedIndex == 0 ? Colors.blue : Colors.grey,
                ),
                label: 'School',
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(
                  const AssetImage('images/video-playdull.png'),
                  color: _selectedIndex == 1 ? Colors.blue : Colors.grey,
                ),
                label: 'E-tube',
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(
                  const AssetImage('images/notificationdull.png'),
                  color: _selectedIndex == 2 ? Colors.blue : Colors.grey,
                ),
                label: 'Notifications',
              ),
              BottomNavigationBarItem(
                icon: ImageIcon(
                  const AssetImage('images/messagedull.png'),
                  color: _selectedIndex == 3 ? Colors.blue : Colors.grey,
                ),
                label: 'Chats',
              ),
            ],
            currentIndex: _selectedIndex,
            selectedItemColor: Colors.blue,
            unselectedItemColor: Colors.grey,
            showUnselectedLabels: true,
            onTap: (index) {
              setState(() {
                _selectedIndex = index;
                _pageController.jumpToPage(index);
              });
            },
          ),
        ),
      );
    }
  }
}
