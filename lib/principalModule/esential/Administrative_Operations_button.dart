// ignore_for_file: camel_case_types, non_constant_identifier_names, file_names

import 'package:flutter/material.dart';

class Administrative_Operations_button extends StatelessWidget {
  final Color color;
  final Color shadow;
  final Color text_color;

  final String imageaddrerss;
  final String text;

  final VoidCallback onTap;

  const Administrative_Operations_button({
    Key? key,
    required this.text_color,
    required this.shadow,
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
          height: 45,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: shadow.withOpacity(0.08),
                spreadRadius: 0,
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(imageaddrerss),
              const SizedBox(
                width: 5,
              ),
              Text(
                text,
                style: TextStyle(
                  color: text_color,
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
