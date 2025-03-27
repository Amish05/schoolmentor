import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/chats/personal/inbox.dart';

class PersonalChatWidget extends StatelessWidget {
  const PersonalChatWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 25, // Example: 5 recent chats
      itemBuilder: (context, index) {
        // Example data
        String personName = 'John Doe';
        String timeAgo = '10 min ago';
        String status = 'Student'; // Example status
        String imageUrl =
            'https://via.placeholder.com/150'; // Example image URL

        return GestureDetector(
          onTap: () {
            // Navigate to ChatDetailScreen
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatDetailScreen(
                  personName: personName,
                  status: status,
                  imageUrl: imageUrl,
                ),
              ),
            );
          },
          child: Container(
            color: Colors.white, // Set background color to white
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset(
                  'images/timtabelimage.png',
                  width: 36.0,
                  height: 36.0,
                ),
              ),
              title: Text(
                personName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                timeAgo,
                style: const TextStyle(
                  fontFamily: 'Sansa Indira',
                  fontWeight: FontWeight.w300,
                ),
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 27.0, vertical: 8.0),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(93, 216, 208, 0.2), // Example color
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Text(
                  status,
                  style: const TextStyle(
                    color: Color.fromRGBO(93, 216, 208, 1), // Text color
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
