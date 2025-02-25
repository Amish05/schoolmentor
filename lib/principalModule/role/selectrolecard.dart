// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class SelectRoleCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback? onPressed;
  bool selected;

  SelectRoleCard({super.key, 
    required this.selected,
    required this.imagePath,
    required this.title,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: selected
                  ? const Color.fromARGB(255, 93, 216, 208)
                  : const Color.fromARGB(255, 255, 255, 255),
              borderRadius: BorderRadius.circular(28),
              image: DecorationImage(
                image: AssetImage(imagePath),
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              fontSize: selected ? 16 : 14,
              color: Colors.black87,
              height: 2,
            ),
          ),
          const SizedBox(height: 5),
          if (selected) Image.asset('images/uparrow.png'),
        ],
      ),
    );
  }
}
