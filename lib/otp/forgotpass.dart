// ignore_for_file: use_build_context_synchronously, library_private_types_in_public_api, non_constant_identifier_names
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/roundButton.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:school_mentor/otp/otp.dart';
import 'package:school_mentor/ServerUser.dart';

class ForgotPassScreen extends StatefulWidget {
  const ForgotPassScreen({Key? key}) : super(key: key);

  @override
  _ForgotPassScreenState createState() => _ForgotPassScreenState();
}

class _ForgotPassScreenState extends State<ForgotPassScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController phoneNoController = TextEditingController();
  // String phoneNo = '';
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
            Uri.parse('${ServerUser().baseUrl}/api/account/reset/password/');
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
          phoneNoController.clear();
          final responseData = jsonDecode(response.body);
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => OTPScreen(
                      otp: responseData['otp'],
                      Phonenumber: phoneNoController.text,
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
            phoneNoController.clear();
            final responseData = jsonDecode(response.body);

            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => OTPScreen(
                        Phonenumber: phoneNoController.text,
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
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                "Reset Password",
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
                "Please enter your phone number to reset \nyour password.",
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
                    const SizedBox(height: 30),
                    _isLoading
                        ? const CircularProgressIndicator(
                            color: Color.fromARGB(255, 78, 116, 249),
                          )
                        : RoundedButton(
                            textColor: Colors.white,
                            color: const Color.fromARGB(255, 78, 116, 249),
                            text: 'Submit',
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                GetOTP(phoneNoController.text);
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
