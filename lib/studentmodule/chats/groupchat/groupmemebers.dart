import 'package:flutter/material.dart';

class GroupMembersScreen extends StatelessWidget {
  final String groupName;

  const GroupMembersScreen({super.key, required this.groupName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          groupName,
          style: const TextStyle(color: Colors.black, fontFamily: 'Poppins'),
          textAlign: TextAlign.center,
        ),
      ),
      body: ListView.builder(
        itemCount: 10, // Example number of group members
        itemBuilder: (context, index) {
          // Example data
          String name = 'Fakhar';
          String fatherName = 'Ahmed Khan';

          // Determine container color based on index
          Color containerColor;
          Color textColor;
          if (index % 2 == 0) {
            containerColor = const Color.fromRGBO(93, 216, 208, 0.14);
            textColor = const Color.fromRGBO(93, 216, 208, 1);
          } else {
            containerColor = const Color.fromRGBO(230, 230, 230, 1);
            textColor = Colors.black;
          }

          // Check if this is the last item
          bool isLastItem = index == 9;

          return Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16.0),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(index == 0 ? 13.0 : 0),
                    topRight: Radius.circular(index == 0 ? 10.0 : 0),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(27, 25, 86, 0.1),
                      offset: Offset(0, 4),
                      blurRadius: 30,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        'Name:',
                        style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'S/O:',
                        style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16.0),
                padding: const EdgeInsets.all(16.0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10.0),
                    bottomRight: Radius.circular(10.0),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color.fromRGBO(27, 25, 86, 0.1),
                      offset: Offset(0, 2),
                      blurRadius: 30,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        name,
                        style: const TextStyle(
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        fatherName,
                        style: const TextStyle(
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8.0), // Add some spacing between groups
            ],
          );
        },
      ),
    );
  }
}
