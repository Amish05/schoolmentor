// ignore_for_file: file_names, overridden_fields
import 'package:flutter/material.dart';

class RoundedButton extends StatelessWidget {
  final Color color;
  final Color textColor;
  final String text;
  final IconData? leadingIcon;
  final VoidCallback? onPressed;
  @override
  final Key? key;

  const RoundedButton({
    this.key,
    required this.textColor,
    required this.color,
    required this.text,
    this.leadingIcon,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double buttonWidth = width * 0.9;
    return SizedBox(
      height: 50,
      width: buttonWidth,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (leadingIcon != null) const Spacer(),
            Text(
              text,
              style: TextStyle(
                fontSize: 16,
                color: textColor,
                fontFamily: 'Poppins',
              ),
            ),
            if (leadingIcon != null) const Spacer(),
            if (leadingIcon != null)
              Icon(
                leadingIcon,
                color: Colors.white,
              ),
          ],
        ),
      ),
    );
  }
}
