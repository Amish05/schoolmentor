// ignore_for_file: use_build_context_synchronously, library_private_types_in_public_api, must_be_immutable, non_constant_identifier_names

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:school_mentor/roundButton.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:school_mentor/login/login.dart';
import 'package:school_mentor/ServerUser.dart';

class SignUpPage extends StatefulWidget {
  late String phoneno;
  SignUpPage(this.phoneno, {super.key});

  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  // TextEditingController phoneNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController organization_nameController = TextEditingController();
  // TextEditingController phone_noController = TextEditingController();
  String? _selectedOrganizationType;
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
    // double height = MediaQuery.of(context).size.height;

    Future<void> signup(
      String email,
      String name,
      String organization_name,
      String selectedOrganizationType,
      String password,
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
            Uri.parse('${ServerUser().baseUrl}/api/account/signup/');
        final response = await http.post(
          apiUrl,
          body: jsonEncode({
            'password': password,
            'email': email,
            'name': name,
            'organization_name': organization_name,
            'organization_type': _selectedOrganizationType,
            'phone': widget.phoneno,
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
            // phoneNumberController.clear();
            passwordController.clear();
            emailController.clear();
            nameController.clear();
            organization_nameController.clear();
            _selectedOrganizationType = '';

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
                    'Sign Up Failed',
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
                        print(response.body);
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
        } catch (e) {
          print(e);
        }
      }
    }

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Text(
                "Add Detials",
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
                "Please Fill all the detials.",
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
                      controller: emailController,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        floatingLabelStyle: TextStyle(
                          color: Color.fromARGB(255, 117, 129, 143),
                        ),
                        prefixIcon: Icon(
                          Icons.mail,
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
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      cursorColor: const Color.fromARGB(255, 117, 129, 143),
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Name',
                        floatingLabelStyle: TextStyle(
                          color: Color.fromARGB(255, 117, 129, 143),
                        ),
                        prefixIcon: Icon(
                          Icons.person,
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
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: _selectedOrganizationType = 'School',
                      decoration: const InputDecoration(
                        labelText: 'Organization type',
                        floatingLabelStyle: TextStyle(
                          color: Color.fromARGB(255, 117, 129, 143),
                        ),
                        prefixIcon: Icon(
                          Icons.location_city_sharp,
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
                      dropdownColor: const Color.fromARGB(255, 244, 245, 246),
                      onChanged: (newValue) {
                        setState(() {
                          _selectedOrganizationType = newValue;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select your Organization Type';
                        }
                        return null;
                      },
                      items: const [
                        DropdownMenuItem(
                          value: 'Organization',
                          child: Text('Organization'),
                        ),
                        DropdownMenuItem(
                          value: 'School',
                          child: Text('School'),
                        ),
                      ],
                    ),

                    //     if (_selectedOrganizationType == null)
                    //       const Text(
                    //         'Please select your Organization Type',
                    //         style: TextStyle(color: Colors.red),
                    //       ),
                    //   ],
                    // ),
                    const SizedBox(height: 12),
                    TextFormField(
                      cursorColor: const Color.fromARGB(255, 117, 129, 143),
                      controller: organization_nameController,
                      decoration: const InputDecoration(
                        labelText: 'Organization Name',
                        floatingLabelStyle: TextStyle(
                          color: Color.fromARGB(255, 117, 129, 143),
                        ),
                        prefixIcon: Icon(
                          Icons.person,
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
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Organization Name';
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
                        prefixIcon: const Icon(
                          Icons.lock,
                          color: Color.fromARGB(255, 117, 129, 143),
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _obscureText = !_obscureText;
                            });
                          },
                          icon: Icon(
                            _obscureText
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: const Color.fromARGB(255, 117, 129, 143),
                          ),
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
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 8),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 244, 245, 246),
                        border: Border.all(
                          color: const Color.fromARGB(255, 244, 245, 246),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.phone,
                            color: Color.fromARGB(255, 117, 129, 143),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              widget.phoneno,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 117, 129, 143),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),
                    _isLoading
                        ? const CircularProgressIndicator(
                            color: Color.fromARGB(255, 78, 116, 249),
                          )
                        : SizedBox(
                            width: MediaQuery.of(context).size.width - 30,
                            child: RoundedButton(
                              textColor: Colors.white,
                              color: const Color.fromARGB(255, 78, 116, 249),
                              text: 'Sign up',
                              // leadingIcon: Icons.login,
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  signup(
                                    emailController.text,
                                    nameController.text,
                                    organization_nameController.text,
                                    _selectedOrganizationType!,
                                    passwordController.text,
                                  );
                                }
                              },
                            ),
                          ),
                    // const SizedBox(height: 12), // Add some space
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const LoginPage()),
                        );
                      },
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Not have an account? ',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              // fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            "Sign In",
                            style: TextStyle(
                              color: Color.fromARGB(255, 78, 116, 249),
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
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
