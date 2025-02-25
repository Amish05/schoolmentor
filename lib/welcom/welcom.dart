// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:school_mentor/roundButton.dart';
import 'package:school_mentor/login/login.dart';

class welcom_Onbarding extends StatelessWidget {
  const welcom_Onbarding({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(children: [
            // SizedBox(
            //   height: height,
            //   width: double.infinity,
            //   child: Stack(children: <Widget>[
            //     Positioned(
            //       top: height / 5,
            //       left: -50,
            //       child: Container(
            //         height: 96,
            //         width: 96,
            //         decoration: BoxDecoration(
            //             color: const Color.fromARGB(255, 92, 91, 253),
            //             borderRadius: BorderRadius.circular(100)),
            //       ),
            //     ),
            //     Positioned(
            //       top: height / 3,
            //       left: width / 6,
            //       child: Container(
            //         height: 24,
            //         width: 24,
            //         decoration: BoxDecoration(
            //             color: const Color.fromARGB(255, 249, 208, 72),
            //             borderRadius: BorderRadius.circular(100)),
            //       ),
            //     ),
            //     Positioned(
            //       top: height / 2.8,
            //       left: width / 5.5,
            //       child: Container(
            //         height: 188,
            //         width: 188,
            //         decoration: BoxDecoration(
            //             color: const Color.fromARGB(255, 225, 75, 90),
            //             borderRadius: BorderRadius.circular(100)),
            //       ),
            //     ),
            //     Positioned(
            //         top: height / 22,
            //         // left: width / 4,
            //         child: SizedBox(
            //           width: width,
            //           child: Image.asset(
            //             'images/Wellcomimg1.png',
            //             width: width,
            //             fit: BoxFit.cover,
            //           ),
            //         )),
            //     // Positioned(
            //     //   top: height / 1.8,
            //     //   right: width / 7.5,
            //     //   child: Container(
            //     //     height: 24,
            //     //     width: 24,
            //     //     decoration: BoxDecoration(
            //     //         color: const Color.fromARGB(255, 44, 180, 236),
            //     //         borderRadius: BorderRadius.circular(100)),
            //     //   ),
            //     // ),
            //     Positioned(
            //       top: height / 2.2,
            //       right: -94,
            //       child: Container(
            //         height: 184,
            //         width: 184,
            //         decoration: BoxDecoration(
            //             color: const Color.fromARGB(255, 249, 208, 72),
            //             borderRadius: BorderRadius.circular(100)),
            //       ),
            //     ),
            Container(
              // margin: const EdgeInsets.only(top: 8, bottom: 8),
              width: width,
              height: height / 1.9,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage("images/splachpng.png"),
                      fit: BoxFit.fill)),
            ),
            const Spacer(),
            const Text(
              "Welcome To\nSchool Mentor",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'inter',
                fontWeight: FontWeight.w700,
                fontSize: 35,
              ),
            ),
            // const Spacer(),
            SizedBox(
              width: width / 1.3,
              child: const Text(
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt dolore magna aliqua",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
            ),
            const Spacer(),
            RoundedButton(
              textColor: Colors.white,
              color: const Color.fromARGB(255, 78, 116, 249),
              text: 'Get Started',
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
            ),
            const SizedBox(
              height: 8,
            ),
          ]),
        ),
      ),
    );
  }
}
