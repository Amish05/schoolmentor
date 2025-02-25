// ignore_for_file: use_build_context_synchronously, camel_case_types, must_be_immutable, library_private_types_in_public_api, non_constant_identifier_names, unused_field, prefer_final_fields, unused_local_variable, file_names

import 'dart:async';
import 'dart:convert';
import 'package:school_mentor/ServerUser.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/principalModule/signup/signup.dart';

class otpForSignUp extends StatefulWidget {
  late String phoneNo;
  late String otp;
  otpForSignUp({Key? key, required this.phoneNo, required this.otp})
      : super(key: key);
  @override
  _otpForSignUpState createState() => _otpForSignUpState();
}

class _otpForSignUpState extends State<otpForSignUp> {
  late TextEditingController passwordController;
  late TextEditingController OTPController;
  late int _timerValue;
  late Timer _resendTimer;
  bool _isLoading = false;
  bool _obscureText = true;
  Connectivity connectivity = Connectivity();
  bool isOffline = true;
  // late String phone=SignUpStart.PhoneNo;
  @override
  void initState() {
    super.initState();
    getConnectivity();
    _timerValue = 120;
    OTPController = TextEditingController();
    passwordController = TextEditingController();
    _startResendTimer();
  }

  @override
  void dispose() {
    _resendTimer.cancel();
    passwordController.dispose();
    OTPController.dispose();
    super.dispose();
  }

  void _startResendTimer() {
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_timerValue > 0) {
          _timerValue--;
        } else {
          _resendTimer.cancel();
        }
      });
    });
  }

  Future<void> _resendOTP() async {
    setState(() {
      _isLoading = true;
    });

    final Uri apiUrl =
        Uri.parse('${ServerUser().baseUrl}/api/account/sendotp/');
    final response = await http.post(
      apiUrl,
      body: jsonEncode({
        'phone': widget.phoneNo,
      }),
      headers: {
        'Content-Type': 'application/json',
      },
    );
    _startResendTimer();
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
    double height = MediaQuery.of(context).size.height;
    Future<void> verifyOTP(
      String otp,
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
            Uri.parse('${ServerUser().baseUrl}/api/account/verifyotp/');
        final response = await http.post(
          apiUrl,
          body: jsonEncode({
            'phone': widget.phoneNo.replaceAll('+', ''),
            'otp': otp,
          }),
          headers: {
            'Content-Type': 'application/json',
          },
        );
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
        try {
          if (response.statusCode == 200) {
            passwordController.clear();
            OTPController.clear();
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => SignUpPage(widget.phoneNo)),
            );
          } else {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: Colors.white,
                  title: const Text(
                    'Failed to Verify',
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
          // ignore: empty_catches
        } catch (e) {}
      }
    }

    Widget resendButton = _timerValue > 0
        ? Text(
            "Resend OTP in $_timerValue seconds",
            style: const TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          )
        : TextButton(
            onPressed: _resendOTP,
            child: const Text(
              "Resend OTP",
              style: TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
    return SafeArea(
      child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const SizedBox(height: 20),
              const Text(
                "Verify Your Number",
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
                "Please Fill the code that we sent\nto your number.",
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 30),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const SizedBox(height: 20.0),
                  _buildOTPField(context, widget.otp),
                  const SizedBox(height: 20.0),
                  _buildPhoneField(context),
                  const SizedBox(height: 40.0),
                  RoundedButton(
                      textColor: Colors.white,
                      color: const Color.fromARGB(255, 78, 116, 249),
                      text: 'Verify',
                      onPressed: () {
                        String otp = OTPController.text;

                        verifyOTP(otp);
                      }),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: resendButton,
                ),
              ),
            ]),
          )),
    );
  }

  Widget _buildOTPField(BuildContext context, String otp) {
    OTPController.text = otp;
    return SizedBox(
      width: double.infinity,
      height: 75.0,
      child: TextField(
        readOnly: true,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 6,
        cursorColor: const Color.fromARGB(255, 117, 129, 143),
        controller: OTPController,
        style: const TextStyle(fontSize: 20.0),
        decoration: const InputDecoration(
          floatingLabelStyle: TextStyle(
            color: Color.fromARGB(255, 117, 129, 143),
          ),
          hintText: 'OTP',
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
      ),
    );
  }

  Widget _buildPhoneField(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 244, 245, 246),
        border: Border.all(
          color: const Color.fromARGB(255, 244, 245, 246),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.person,
            color: Color.fromARGB(255, 117, 129, 143),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              widget.phoneNo,
              style: const TextStyle(
                fontSize: 16,
                color: Color.fromARGB(255, 117, 129, 143),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
