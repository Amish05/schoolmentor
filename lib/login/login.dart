// ignore_for_file: use_build_context_synchronously, library_private_types_in_public_api

import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/branches/branches.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/otp/forgotpass.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // late Map<String, dynamic> user_detail_home = {};
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController phoneNoController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscureText = true;
  Connectivity connectivity = Connectivity();
  bool isOffline = true;

  @override
  void initState() {
    super.initState();
    getConnectivity();
  }

  // Future<void> getUserInfo(String accessToken, final userId) async {
  //   final Uri apiUrl =
  //       Uri.parse('${ServerUser().baseUrl}/api/account/$userId/user/permission/');
  //   final response = await http.post(
  //     apiUrl,
  //     headers: {
  //       'Authorization': 'Bearer ${ServerUser().userToken}',
  //     },
  //   );

  //   if (response.statusCode == 200) {
  //     final Map<String, dynamic>? data = json.decode(response.body);
  //     if (data != null) {
  //       setState(() {
  //         user_detail_home = data;
  //       });
  //     } else {
  //       print('Failed to fetch user information or permission data is null');
  //     }
  //   } else {
  //     print('Failed to fetch user information');
  //   }
  // }

  Future<void> getConnectivity() async {
    late ConnectivityResult result;
    try {
      result = await connectivity.checkConnectivity();
    } on PlatformException {
      return;
    }

    if (!mounted) {
      return Future.value(null);
    }

    return updateConnectionStatus(result);
  }

  Future<void> updateConnectionStatus(ConnectivityResult result) async {
    if (result == ConnectivityResult.none) {
      setState(() {
        isOffline = true;
      });
    } else {
      setState(() {
        isOffline = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // double width = MediaQuery.of(context).size.width;
    // double height = MediaQuery.of(context).size.height;

    Future<void> signIn(String phoneNumber, String password) async {
      log('Starting sign-in process...');
      if (isOffline) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('No Internet Connection'),
              content:
                  const Text('Please connect to the internet to continue.'),
              actions: <Widget>[
                ElevatedButton(
                  style: const ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      Color.fromARGB(255, 78, 116, 249),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('OK'),
                ),
              ],
            );
          },
        );
        return;
      } else {
        setState(() {
          _isLoading = true;
        });

        final Uri apiUrl =
            Uri.parse('${ServerUser().baseUrl}/api/account/signin/');
        final response = await http.post(
          apiUrl,
          body: jsonEncode({
            'phone': phoneNumber.replaceAll(' ', ''),
            'password': password,
          }),
          headers: {
            'Content-Type': 'application/json',
          },
        );
        log('API call response status code: ${response.statusCode}');
        log('API call response body: ${response.body}');

        setState(() {
          _isLoading = false;
        });

        if (response.statusCode == 200) {
          phoneNoController.clear();
          passwordController.clear();
          final responseData = jsonDecode(response.body);
          ServerUser().updateUsertoken(
            token: responseData['access_token'],
          );
          ServerUser().updateUserPhone(
            phoneno: responseData['phone'],
          );

          // final user_id = responseData['id'];
          // getUserInfo(accessToken, user_id);

          // Navigator.push(
          //   context,
          //   MaterialPageRoute(
          //       builder: (context) => Home(
          //             user_id: user_id,
          //             user_token: accessToken,
          //             user_detail_home: user_detail_home,
          //           )),
          // );

          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => const BranchesScreen(
                   )),
          );
        } else {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                backgroundColor: Colors.white,
                title: const Text(
                  'Login Failed',
                  style: TextStyle(
                    fontFamily: 'inter',
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                  ),
                ),
                content: const Text(
                  'Invalid phone number or password. Please try again.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
                actions: <Widget>[
                  ElevatedButton(
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Color.fromARGB(255, 78, 116, 249),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text(
                      'OK',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              );
            },
          );
        }
      }
    }

    double width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Welcome back!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                      color: Colors.black87,
                      height: 2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const TutorialButton(),
                  const SizedBox(height: 60),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          cursorColor: const Color.fromARGB(255, 117, 129, 143),
                          controller: phoneNoController,
                          maxLength: 12,
                          decoration: const InputDecoration(
                            
                            labelText: 'Phone No',
                            hintText: '923XXXXXXXXX',
                            hintStyle: TextStyle(
                              color: Color.fromARGB(255, 117, 129, 143),
                            ),
                            floatingLabelStyle: TextStyle(
                              color: Color.fromARGB(255, 117, 129, 143),
                            ),
                            border: InputBorder.none,
                            prefixIcon: Icon(Icons.call),
                            filled: true,
                            fillColor: Color.fromARGB(255, 244, 245, 246),
                            errorBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            errorStyle: TextStyle(height: 0),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your Phone No';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          cursorColor: const Color.fromARGB(255, 117, 129, 143),
                          controller: passwordController,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            floatingLabelStyle: const TextStyle(
                              color: Color.fromARGB(255, 117, 129, 143),
                            ),
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _obscureText = !_obscureText;
                                });
                              },
                              icon: Icon(_obscureText
                                  ? Icons.visibility
                                  : Icons.visibility_off),
                            ),
                            border: InputBorder.none,
                            filled: true,
                            fillColor: const Color.fromARGB(255, 244, 245, 246),
                            errorBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            errorStyle: const TextStyle(height: 0),
                          ),
                          obscureText: _obscureText,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            return null;
                          },
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const ForgotPassScreen()),
                                );
                              },
                              child: const Text(
                                "Forgot Password?",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _isLoading
                            ? const CircularProgressIndicator(
                                color: Color.fromARGB(255, 78, 116, 249),
                              )
                            : RoundedButton(
                                textColor: Colors.white,
                                color: const Color.fromARGB(255, 78, 116, 249),
                                text: 'Sign In',
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    signIn(
                                      phoneNoController.text,
                                      passwordController.text,
                                    );
                                  }
                                },
                              ),
                        const SizedBox(
                          height: 12,
                        ),
                        SizedBox(
                          width: width * 0.9,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                side: const BorderSide(
                                    color: Color.fromARGB(255, 78, 116, 249),
                                    width: 1),
                              ),
                            ),
                            child: const Text(
                              'Demo',
                              style: TextStyle(
                                color: Color.fromARGB(255, 78, 116, 249),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 60,
                        ),
                        // TextButton(
                        //   onPressed: () {
                        //     Navigator.push(
                        //       context,
                        //       MaterialPageRoute(
                        //           builder: (context) => const SignUpStart()),
                        //     );
                        //   },
                        //   child: const Row(
                        //     mainAxisAlignment: MainAxisAlignment.center,
                        //     children: [
                        //       Text(
                        //         "Don't have an account? ",
                        //         style: TextStyle(
                        //           fontFamily: 'Poppins',
                        //           // fontWeight: FontWeight.w400,
                        //           fontSize: 12,
                        //           color: Colors.black,
                        //         ),
                        //       ),
                        //       Text(
                        //         "Sign UP",
                        //         style: TextStyle(
                        //           color: Color.fromARGB(255, 78, 116, 249),
                        //           fontFamily: 'Poppins',
                        //           fontWeight: FontWeight.w500,
                        //           fontSize: 16,
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
