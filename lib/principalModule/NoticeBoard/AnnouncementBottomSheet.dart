import 'package:flutter/material.dart';

class AnnouncementBottomSheet extends StatelessWidget {
  final String forWhom;
  final String date;
  final String details;

  const AnnouncementBottomSheet({super.key, 
    required this.forWhom,
    required this.date,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              const Text(
                "Meeting in Conference",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 48), // Add space to balance the row
            ],
          ),
          const SizedBox(height: 16),
          _buildInfoRow("Announcement For", forWhom),
          const SizedBox(height: 8),
          _buildInfoRow("Announcement Date", date),
          const SizedBox(height: 8),
          _buildInfoRow("Announcement Details", details),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Poppins',
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
              fontFamily: 'Poppins',
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w400),
        ),
      ],
    );
  }
}
