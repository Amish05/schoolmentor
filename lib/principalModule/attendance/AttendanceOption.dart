import 'package:flutter/material.dart';

class AttendanceOption extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool?> onChanged;
  final Color checkColor;

  const AttendanceOption({super.key, 
    required this.label,
    required this.value,
    required this.onChanged,
    required this.checkColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onChanged(!value);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: value ? checkColor : Colors.grey,
                  width: 1.0,
                ),
                color: value ? checkColor : Colors.transparent,
              ),
              child: Padding(
                padding: const EdgeInsets.all(1.0),
                child: value
                    ? const Icon(
                        Icons.check,
                        size: 20.0,
                        color: Colors.white,
                      )
                    : const Icon(
                        Icons.circle,
                        size: 20.0,
                        color: Colors.transparent,
                      ),
              ),
            ),
            const SizedBox(width: 10.0),
            Text(
              label,
              style: const TextStyle(
                  fontFamily: 'Poppins',
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
