import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/chats/personal/Personal.dart';
import 'package:school_mentor/principalModule/chats/groupchat/groupchat.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  bool _showPersonalChats = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text(
              'CHATS',
              style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Color.fromRGBO(15, 15, 15, 0.918)),
            ),
            const SizedBox(width: 138), // Add some space between the text and icon
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromARGB(255, 93, 216, 208),
              ),
              child: const Icon(
                Icons.person, // Change to your desired icon
                color:
                    Colors.white, // Change to grey or any other desired color
              ),
            ),
          ],
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _showPersonalChats = true;
                      });
                    },
                    child: Stack(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.person,
                              color: _showPersonalChats
                                  ? Colors.blue
                                  : Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Personal',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: _showPersonalChats
                                    ? Colors.blue
                                    : Colors.black,
                              ),
                            ),
                          ],
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            height: 2,
                            color: _showPersonalChats
                                ? Colors.blue
                                : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _showPersonalChats = false;
                      });
                    },
                    child: Stack(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.group,
                              color: !_showPersonalChats
                                  ? Colors.blue
                                  : Colors.grey,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Groups',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: !_showPersonalChats
                                    ? Colors.blue
                                    : Colors.black,
                              ),
                            ),
                          ],
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            height: 2,
                            color: !_showPersonalChats
                                ? Colors.blue
                                : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child:
                _showPersonalChats ? const PersonalChatWidget() : const GroupChatWidget(),
          ),
        ],
      ),
    );
  }
}
