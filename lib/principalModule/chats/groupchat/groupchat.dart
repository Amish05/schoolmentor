import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/chats/groupchat/groupmemebers.dart';
import 'package:school_mentor/principalModule/chats/personal/inbox.dart';

class GroupChatWidget extends StatelessWidget {
  const GroupChatWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 9, // Display 5 different group chats
      itemBuilder: (context, index) {
        // Example data
        String groupName = 'Prep II';
        String groupType = 'Official';
        List<String> groupMembers = [
          'Person 1',
          'Person 2',
          'Person 3',
          'Person 4',
          'Person 5',
          // Add more members if needed
        ];

        return GestureDetector(
          onTap: () {
            // Navigate to ChatDetailScreen when a group is tapped
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatDetailScreen(
                  personName:
                      groupName, // Pass the group name as the personName parameter
                  status:
                      groupType, // Pass the group type as the status parameter
                  imageUrl:
                      'images/timtabelimage.png', // Pass a default image URL or replace it with the actual image URL
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(
                vertical: 8.0, horizontal: 16.0), // Adjust padding
            child: Container(
              padding: const EdgeInsets.all(8.0),
              width: MediaQuery.of(context).size.width - 32, // Adjust width
              height: 120.0, // Adjust height
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10.0),
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromRGBO(27, 25, 86, 0.1), // Shadow color
                    spreadRadius: 3,
                    blurRadius: 5,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 45,
                        height: 49,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(10.0), // Rounded corners
                          color: const Color.fromRGBO(244, 245, 246, 1),
                        ),
                        child: Center(
                          child: Text(
                            '${groupMembers.length}',
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 19,
                              fontWeight: FontWeight.w600,
                              color: Color.fromRGBO(93, 216, 208, 1),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              groupName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              groupType,
                              style: const TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                // Display profile pictures of 4 group members
                                for (int i = 0; i < 4; i++)
                                  const CircleAvatar(
                                    radius: 12,
                                    backgroundImage:
                                        AssetImage('images/timtabelimage.png'),
                                    // You can replace this with actual profile pictures
                                  ),
                                const SizedBox(width: 4),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Positioned(
                    top: 20,
                    right: 20,
                    child: GestureDetector(
                      onTap: () {
                        // Navigate to the GroupMembersScreen
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                GroupMembersScreen(groupName: groupName),
                          ),
                        );
                      },
                      child: Image.asset(
                        'images/forward_arrow.png',
                        width: 52.0,
                        height: 56.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
