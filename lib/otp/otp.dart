// ignore_for_file: use_build_context_synchronously, non_constant_identifier_names, must_be_immutable, library_private_types_in_public_api, no_leading_underscores_for_local_identifiers, unused_local_variable, unused_field

import 'dart:async';
import 'dart:convert';
import 'package:school_mentor/ServerUser.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:http/http.dart' as http;
import '../login/login.dart';

class OTPScreen extends StatefulWidget {
  String Phonenumber;
  late String otp;
  OTPScreen({
    required this.Phonenumber,
    required this.otp,
    Key? key,
  }) : super(key: key);

  @override
  _OTPScreenState createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  late TextEditingController passwordController;
  late TextEditingController OTPController;
  late int _timerValue;
  late Timer _resendTimer;
  bool _isLoading = false;
  bool _obscureText = true;
  Connectivity connectivity = Connectivity();
  bool isOffline = true;
  @override
  void initState() {
    _timerValue = 120;
    super.initState();
    getConnectivity();
    OTPController = TextEditingController();
    passwordController = TextEditingController();
    _startResendTimer(); // Call _startResendTimer function here
  }

  @override
  void dispose() {
    OTPController.dispose();
    _resendTimer.cancel();
    passwordController.dispose();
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
    // double height = MediaQuery.of(context).size.height;
    Future<void> verifyOTP(String otp, String password) async {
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

        final Uri apiUrl = Uri.parse(
            '${ServerUser().baseUrl}/api/account/reset/password/complete/');
        final response = await http.post(
          apiUrl,
          body: jsonEncode({
            'password': password,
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
            OTPController.clear();
            passwordController.clear();

            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
            );
          } else {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: Colors.white,
                  title: const Text(
                    'Failed to change password',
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

    Future<void> resendOTP() async {
      setState(() {
        _isLoading = true;
      });

      final Uri apiUrl =
          Uri.parse('${ServerUser().baseUrl}/api/account/sendotp/');
      final response = await http.post(
        apiUrl,
        body: jsonEncode({
          'phone': widget.Phonenumber,
        }),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      _timerValue = 120; // Reset timer value
      _startResendTimer(); // Restart the timer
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
            onPressed: resendOTP,
            child: const Text(
              "Resend",
              style: TextStyle(
                color: Color.fromARGB(255, 78, 116, 249),
                fontWeight: FontWeight.w400,
                fontSize: 16,
              ),
            ),
          );
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
          ),
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Verify Your Phone Number",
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
                  "Please Fill the code that we sent\nTo Your Number",
                  style: TextStyle(
                    color: Colors.black,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const SizedBox(height: 20.0),
                    _buildOTPField(context, widget.otp),
                    const SizedBox(height: 10.0),
                    _buildPasswordField(context),
                    const SizedBox(height: 10.0),
                    resendButton,
                    const SizedBox(height: 20.0),
                    RoundedButton(
                        color: const Color.fromARGB(255, 78, 116, 249),
                        text: 'Continue',
                        textColor: Colors.white,
                        onPressed: () {
                          String otp = widget.otp;
                          String password = passwordController.text;

                          verifyOTP(otp, password);
                        }),
                  ],
                ),
              ],
            ),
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

  Widget _buildPasswordField(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50.0,
      child: TextField(
        cursorColor: const Color.fromARGB(255, 117, 129, 143),
        controller: passwordController,
        keyboardType: TextInputType.visiblePassword,
        obscureText: _obscureText,
        style: const TextStyle(fontSize: 20.0),
        decoration: InputDecoration(
          floatingLabelStyle: const TextStyle(
            color: Color.fromARGB(255, 117, 129, 143),
          ),
          suffixIcon: IconButton(
            onPressed: () {
              setState(() {
                _obscureText = !_obscureText;
              });
            },
            icon: Icon(_obscureText ? Icons.visibility : Icons.visibility_off),
          ),
          labelText: 'Password',
          prefixIcon: const Icon(Icons.lock),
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
      ),
    );
  }
}
