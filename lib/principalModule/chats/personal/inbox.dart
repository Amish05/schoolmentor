import 'dart:io';
import 'package:contacts_service/contacts_service.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:school_mentor/principalModule/chats/bottommenu/contact.dart';
import 'package:school_mentor/principalModule/chats/bottommenu/mediaicon.dart';

import '../bottommenu/cameraicon.dart';
import '../bottommenu/docicon.dart';
import '../bottommenu/mediaicon.dart';

class ChatDetailScreen extends StatefulWidget {
  final String personName;
  final String status;
  final String imageUrl;
  String? selectedContactName;
  String? selectedContactNumber;

  ChatDetailScreen({super.key, 
    required this.personName,
    required this.status,
    required this.imageUrl,
  });

  @override
  _ChatDetailScreenState createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  String? selectedPicturePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                'images/timtabelimage.png',
                width: 36.0,
                height: 36.0,
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.personName,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 2),
              ],
            ),
            const SizedBox(
              width: 59,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.6),
              decoration: BoxDecoration(
                color: const Color.fromRGBO(93, 216, 208, 0.2),
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: Text(
                widget.status,
                style: const TextStyle(
                  color: Color.fromRGBO(93, 216, 208, 1),
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(8),
              reverse: true, // To display messages from bottom to top
              children: [
                _buildMessage(
                  isReceived: true,
                  message: 'Hello there!',
                  time: '9:00 AM',
                  isImage: false,
                ),
                _buildMessage(
                  isReceived: false,
                  message: 'Hi, shami how are you?',
                  time: '9:01 AM',
                  isImage: false,
                ),
                _buildMessage(
                  isReceived: true,
                  message: 'I am good, thank you.',
                  time: '9:02 AM',
                  isImage: true,
                ),
                _buildMessage(
                  isReceived: false,
                  message: 'That\'s great!',
                  time: '9:03 AM',
                  isImage: false,
                ),
              ],
            ),
          ),
          _buildMessageInputField(context),
        ],
      ),
    );
  }

  Widget _buildMessage(
      {required bool isReceived,
      required String message,
      required String time,
      required bool isImage}) {
    if (isImage) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment:
              isReceived ? MainAxisAlignment.start : MainAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'images/chatimage.jpeg',
                    width: 150,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    } else {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment:
              isReceived ? MainAxisAlignment.start : MainAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isReceived ? Colors.grey[200] : Colors.purple,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message,
                    style: TextStyle(
                      color: isReceived ? Colors.black : Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: TextStyle(
                      color: isReceived ? Colors.black54 : Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildMessageInputField(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.attach_file),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return Container(
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 247, 246, 246),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.close),
                                color: const Color.fromARGB(255, 36, 33, 33),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                              const Text(
                                'Share Content',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(
                                width: 50,
                              ),
                            ],
                          ),
                        ),
                        _buildAttachmentMenu(context),
                      ],
                    ),
                  );
                },
              );
            },
          ),
          Expanded(
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 15),
              decoration: BoxDecoration(
                color: const Color.fromARGB(68, 106, 170, 233),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send),
            color: Colors.purple,
            onPressed: () {
              // Send message functionality here
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAttachmentMenu(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildMenuItem('images/camera.png', 'Camera', () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CameraScreen(),
            ),
          );
        }),
        _buildMenuItem('images/doc.png', 'Documents', () {
          // Open file picker
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const docpicker(title: ''),
            ),
          );
        }),
        _buildMenuItem('images/media.png', 'Media', () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ImagePickerExample(),
            ),
          );
        }),
        _buildMenuItem('images/contact.png', 'Contact', () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ContactScreen(),
            ),
          );
        }),
        _buildMenuItem('images/location.png', 'Location', () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ContactScreen(),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildMenuItem(String imagePath, String label, Function()? onTap) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          child: Row(
            children: [
              const SizedBox(width: 25),
              Container(
                width: 50,
                height: 50,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                ),
                child: Image.asset(
                  imagePath,
                  width: 24,
                  height: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                label,
                style: const TextStyle(
                  color: Color.fromARGB(255, 24, 23, 23),
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 2),
        const Divider(
          color: Color(0xFFF5F6F6),
          thickness: 1,
        ),
      ],
    );
  }
}
