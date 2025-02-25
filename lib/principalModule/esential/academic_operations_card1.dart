// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';

class homecard extends StatelessWidget {

  final String imageaddrerss;
  final String text;
  final VoidCallback onTap;

  const homecard({
    Key? key,
    required this.imageaddrerss,
    required this.text,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color:const Color.fromARGB(255, 255, 255, 255),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 129, 128, 128).withOpacity(0.08),
                    spreadRadius: 0,
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Image.asset(imageaddrerss)),
          const SizedBox(
            height: 5,
          ),
          Text(
            text,
            style: const TextStyle(
              color: Colors.black,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
