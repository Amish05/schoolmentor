// ignore_for_file: use_build_context_synchronously, library_private_types_in_public_api, non_constant_identifier_names, file_names
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/roundButton.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:school_mentor/principalModule/signup/otpForSignUp.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:school_mentor/ServerUser.dart';

class SignUpStart extends StatefulWidget {
  const SignUpStart({Key? key}) : super(key: key);

  @override
  _SignUpStartState createState() => _SignUpStartState();
}

class _SignUpStartState extends State<SignUpStart> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late String PhoneNo = '';
  bool _isLoading = false;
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
    // double height = MediaQuery.of(context).size.height;

    Future<void> GetOTP(String phoneNumber) async {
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
            Uri.parse('${ServerUser().baseUrl}/api/account/sendotp/');
        final response = await http.post(
          apiUrl,
          body: jsonEncode({
            'phone': phoneNumber.replaceAll('+', ''),
          }),
          headers: {
            'Content-Type': 'application/json',
          },
        );

        setState(() {
          _isLoading = false;
        });

        if (response.statusCode == 200) {
          PhoneNo = '';
          final responseData = jsonDecode(response.body);
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => otpForSignUp(
                      phoneNo: phoneNumber.replaceAll('+', ''),
                      otp: responseData['otp'],
                    )),
          );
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
            final responseData = jsonDecode(response.body);
            PhoneNo = '';
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => otpForSignUp(
                        phoneNo: phoneNumber.replaceAll('+', ''),
                        otp: responseData['otp'],
                      )),
            );
          } else {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: Colors.white,
                  title: const Text(
                    'Failed To send OTP',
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
        appBar: AppBar(
          backgroundColor: Colors.white,
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                "Create Account",
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),
              const SizedBox(
                height: 6,
              ),
              const Text(
                "Please enter your phone number to create \nyour account.",
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 30),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    IntlPhoneField(
                      cursorColor: const Color.fromARGB(255, 117, 129, 143),
                      dropdownIconPosition: IconPosition.trailing,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        floatingLabelStyle: TextStyle(
                          color: Color.fromARGB(255, 117, 129, 143),
                        ),
                        border: InputBorder.none,
                        filled: true,
                        fillColor: Color.fromARGB(255, 244, 245, 246),
                        errorBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        errorStyle: TextStyle(height: 0),
                      ),
                      initialCountryCode: 'PK',
                      onChanged: (phone) {
                        PhoneNo = phone.completeNumber;
                      },
                    ),
                    const SizedBox(height: 40),
                    _isLoading
                        ? const CircularProgressIndicator(
                            color: Color.fromARGB(255, 78, 116, 249),
                          )
                        : RoundedButton(
                            textColor: Colors.white,
                            color: const Color.fromARGB(255, 78, 116, 249),
                            text: 'Continue',
                            // leadingIcon: Icons.login,
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                GetOTP(PhoneNo);
                              }
                            },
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
