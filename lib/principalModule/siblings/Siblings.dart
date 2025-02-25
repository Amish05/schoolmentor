// ignore_for_file: camel_case_types, file_names, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:school_mentor/tutorialButton.dart';

class Siblings extends StatefulWidget {
  const Siblings({super.key});

  @override
  State<Siblings> createState() => _SiblingsState();
}

class _SiblingsState extends State<Siblings> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Siblings',
            style: TextStyle(
              color: Colors.black,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const TutorialButton(),
              const SizedBox(
                height: 10,
              ),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildSiblingsCard(
                          ImageAddress: 'images/silibings.png',
                          cardTitel: 'Craig',
                          Description: 'BB',
                          ButtonTxt: 'IV-A',
                          onChanged: () {
                            print('silibing pressed');
                          }),
                      _buildSiblingsCard(
                          ImageAddress: 'images/silibings.png',
                          cardTitel: 'Craig',
                          Description: 'BB',
                          ButtonTxt: 'IV-A',
                          onChanged: () {
                            print('silibing pressed');
                          }),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildSiblingsCard(
                          ImageAddress: 'images/silibings.png',
                          cardTitel: 'Craig',
                          Description: 'BB',
                          ButtonTxt: 'IV-A',
                          onChanged: () {
                            print('silibing pressed');
                          }),
                      _buildSiblingsCard(
                          ImageAddress: 'images/silibings.png',
                          cardTitel: 'Craig',
                          Description: 'BB',
                          ButtonTxt: 'IV-A',
                          onChanged: () {
                            print('silibing pressed');
                          }),
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSiblingsCard({
    required String ImageAddress,
    required String cardTitel,
    required String Description,
    required String ButtonTxt,
    required Function() onChanged,
  }) {
    return Container(
        padding: const EdgeInsets.all(10.0),
        height: 204,
        width: MediaQuery.of(context).size.width * 0.38,
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: const Color.fromARGB(255, 255, 255, 255),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                ImageAddress,
                width: 60,
                height: 60,
              ),
            ),
            Text(
              cardTitel,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: Colors.black87,
                height: 2,
              ),
            ),
            Text(
              Description,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Color.fromARGB(255, 117, 129, 143),
                height: 2,
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                  onPressed: onChanged,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(178, 244, 245, 246),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    ButtonTxt,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color: Color.fromARGB(255, 108, 93, 211),
                      height: 2,
                    ),
                  )),
            )
          ],
        ));
  }
}
