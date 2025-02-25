// ignore_for_file: camel_case_types, file_names

import 'package:flutter/material.dart';

class Administrative_Operations_card extends StatelessWidget {
  final Color color;
  final String imageaddrerss;
  final String text;
  final VoidCallback onTap;

  const Administrative_Operations_card({
    Key? key,
    required this.color,
    required this.imageaddrerss,
    required this.text,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          width: 105,
          height: 117,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: const Color.fromARGB(255, 72, 72, 72).withOpacity(0.08),
                spreadRadius: 0,
                blurRadius: 25,
                offset: const Offset(8, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(imageaddrerss),
              const SizedBox(
                height: 10,
              ),
              Text(
                text,
                style: const TextStyle(
                  color: Colors.black,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ],
          )),
    );
  }
}
