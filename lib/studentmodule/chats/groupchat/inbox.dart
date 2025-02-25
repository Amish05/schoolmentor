import 'dart:io';
import 'package:flutter/material.dart';
import 'package:contacts_service/contacts_service.dart';
import 'package:permission_handler/permission_handler.dart';

class ChatDetailScreen extends StatefulWidget {
  final String personName;
  final String imageUrl;
  String? selectedContactName;
  String? selectedContactNumber;

  ChatDetailScreen({
    required this.personName,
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
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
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
            SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.personName,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 2),
              ],
            ),
            SizedBox(width: 59),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.6),
              decoration: BoxDecoration(
                color: Color.fromRGBO(93, 216, 208, 0.2),
                borderRadius: BorderRadius.circular(20.0),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(8),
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
                  message: 'Hi, how are you?',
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
        padding: EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment:
              isReceived ? MainAxisAlignment.start : MainAxisAlignment.end,
          children: [
            Container(
              padding: EdgeInsets.all(8),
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
                  SizedBox(height: 4),
                  Text(
                    time,
                    style: TextStyle(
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
        padding: EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment:
              isReceived ? MainAxisAlignment.start : MainAxisAlignment.end,
          children: [
            Container(
              padding: EdgeInsets.all(12),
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
                  SizedBox(height: 4),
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
      padding: EdgeInsets.all(8),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.attach_file),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 247, 246, 246),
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
                                icon: Icon(Icons.close),
                                color: Color.fromARGB(255, 36, 33, 33),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                              Text(
                                'Share Content',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(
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
              padding: EdgeInsets.symmetric(vertical: 2, horizontal: 15),
              decoration: BoxDecoration(
                color: Color.fromARGB(68, 106, 170, 233),
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.send),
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
        _buildMenuItem(Icons.camera_alt, 'Camera', () {
          // Navigate to the camera screen when camera icon is pressed
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CameraScreen(),
            ),
          );
        }),
        _buildMenuItem(Icons.insert_drive_file, 'Documents', () {
          // Open file picker
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => docpicker(title: ''),
            ),
          );
        }),
        _buildMenuItem(Icons.perm_media, 'Media', () {
          // Open file picker
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ImagePickerExample(),
            ),
          );
        }),
        _buildMenuItem(Icons.contacts, 'Contact', () {
          // Select contact
          _selectContact();
        }),
        _buildMenuItem(Icons.location_on, 'Location', null),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String label, Function()? onTap) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          child: Row(
            children: [
              SizedBox(width: 25),
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.black),
              ),
              SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(
                  color: const Color.fromARGB(255, 24, 23, 23),
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 2),
        Divider(
          color: Color(0xFFF5F6F6),
          thickness: 1,
        ),
      ],
    );
  }

  Future<void> _selectContact() async {
    try {
      var status = await Permission.contacts.request();
      if (status.isGranted) {
        // Permission granted, fetch contacts
        Iterable<Contact> contacts = await ContactsService.getContacts();
        // Handle contacts
        // For simplicity, let's just print the first contact found
        if (contacts.isNotEmpty) {
          var firstContact = contacts.first;
          print('First contact: ${firstContact.displayName}');
          print('Phone numbers: ${firstContact.phones}');
        } else {
          print('No contacts found');
        }
      } else {
        // Permission denied, handle accordingly
        throw 'Permission denied';
      }
    } catch (e) {
      print('Error selecting contact: $e');
    }
  }
}

// Dummy screens for demonstration purposes
class CameraScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Camera'),
      ),
      body: Center(
        child: Text('Camera Screen'),
      ),
    );
  }
}

class docpicker extends StatelessWidget {
  final String title;

  const docpicker({Key? key, required this.title}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Text('Document Picker Screen'),
      ),
    );
  }
}

class ImagePickerExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Media'),
      ),
      body: Center(
        child: Text('Media Picker Screen'),
      ),
    );
  }
}
