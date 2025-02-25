// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';

class logo extends StatelessWidget {
  const logo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      height: 230,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 41.5,
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage('images/logo.png'), fit: BoxFit.fitWidth),
            ),
          ),
          Container(
            width: 136,
            height: 31.62,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('images/titel.png'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
