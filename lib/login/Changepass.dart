// ignore_for_file: use_build_context_synchronously, library_private_types_in_public_api, file_names, prefer_typing_uninitialized_variables, non_constant_identifier_names

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/ServerUser.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class ChangePassword extends StatefulWidget {
  final accessToken;
  const ChangePassword({Key? key, required this.accessToken}) : super(key: key);

  @override
  _ChangePasswordState createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  List<String> permissions = [];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController OldPassController = TextEditingController();
  TextEditingController NewPassController = TextEditingController();
  bool _isLoading = false;
  bool _obscureText = true;
  Connectivity connectivity = Connectivity();
  bool isOffline = true;

  @override
  void initState() {
    super.initState();
    getConnectivity();
  }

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
    double height = MediaQuery.of(context).size.height;

    Future<void> Changepass(
      String OldPass,
      String NewPass,
      String accessToken,
    ) async {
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
            Uri.parse('${ServerUser().baseUrl}/api/account/change/password/');
        final response = await http.post(
          apiUrl,
          body: jsonEncode({
            'old_password': OldPass,
            'new_password': NewPass,
          }),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer ${ServerUser().userToken}',
          },
        );

        setState(() {
          _isLoading = false;
        });

        if (response.statusCode == 200) {
          OldPassController.clear();
          NewPassController.clear();
          const snackBar = SnackBar(
            content: Text('Your password has been changed successfully.!'),
          );

          ScaffoldMessenger.of(context).showSnackBar(snackBar);
          Navigator.pop(context);
        } else {
          final Map<String, dynamic> responseData = json.decode(response.body);
          final dynamic errorMessage = responseData.isNotEmpty
              ? responseData.values.first
              : 'Something went wrong.';

          String formattedErrorMessage = '';
          if (errorMessage is String) {
            formattedErrorMessage = errorMessage;
          } else if (errorMessage is List) {
            formattedErrorMessage = errorMessage.join('\n');
          } else {
            formattedErrorMessage = 'Unexpected error occurred.';
          }
          setState(() {
            _isLoading = false;
          });

          if (response.statusCode == 200) {
            OldPassController.clear();
            NewPassController.clear();
            const snackBar = SnackBar(
              content: Text('Your password has been changed successfully.!'),
            );

            ScaffoldMessenger.of(context).showSnackBar(snackBar);
            Navigator.pop(context);
          } else {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: Colors.white,
                  title: const Text(
                    'Failed To change password',
                    style: TextStyle(
                      fontFamily: 'inter',
                      fontWeight: FontWeight.w700,
                      fontSize: 24,
                    ),
                  ),
                  content: Text(
                    formattedErrorMessage,
                    style: const TextStyle(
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
    }

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: height / 2.5,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color.fromARGB(255, 44, 180, 236),
                      Color.fromARGB(255, 92, 91, 253)
                    ],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(120),
                    bottomRight: Radius.circular(120),
                  ),
                ),
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      top: height * 0.2,
                      left: -50,
                      child: Container(
                        height: 96,
                        width: 96,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                    ),
                    Center(
                        child: Image.asset(
                      'images/logo.png',
                    )),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Change Password for\nSchool Mentor",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  fontSize: 35,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: OldPassController,
                        decoration: InputDecoration(
                          labelText: 'Old Password',
                          prefixIcon: const Icon(Icons.lock),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                                color: Color.fromARGB(255, 92, 91, 253)),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your old password';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: NewPassController,
                        decoration: InputDecoration(
                          labelText: 'New Password',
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
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                                color: Color.fromARGB(255, 92, 91, 253)),
                          ),
                        ),
                        obscureText: _obscureText,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your new password';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 40),
                      _isLoading
                          ? const CircularProgressIndicator(
                              color: Color.fromARGB(255, 78, 116, 249),
                            )
                          : RoundedButton(
                              color: const Color.fromARGB(255, 78, 116, 249),
                              textColor: Colors.white,
                              text: 'Change Password',
                              leadingIcon: Icons.login,
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  Changepass(
                                    OldPassController.text,
                                    NewPassController.text,
                                    widget.accessToken,
                                  );
                                }
                              },
                            ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
