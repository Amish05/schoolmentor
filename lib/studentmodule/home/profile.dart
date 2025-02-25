import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final Map<String, dynamic> userData;
  final double screenWidth;
  final double screenHeight;

  const ProfilePage({
    Key? key,
    required this.userData,
    required this.screenWidth,
    required this.screenHeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Profile',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildProfileImage(),
               const SizedBox(height: 20),
                _buildProfileText('Name', userData['name'] ?? 'Unknown'),
                _buildProfileText('Email', userData['email'] ?? 'Unknown'),
                _buildProfileText('Phone', userData['phone'] ?? 'Unknown'),
                _buildProfileText('Address', userData['address'] ?? 'Unknown'),
                _buildProfileText('Country', userData['country'] ?? 'Unknown'),
                _buildProfileText('City', userData['city'] ?? 'Unknown'),
                _buildProfileText('State', userData['state'] ?? 'Unknown'),
                _buildProfileText('Zip Code', userData['zip_code'] ?? 'Unknown'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileImage() {
    final imageUrl = userData['image_url'];
    return CircleAvatar(
      radius: 50,
      backgroundColor: Colors.grey[200],
      backgroundImage: imageUrl != null
          ? NetworkImage(imageUrl)
          : const AssetImage('images/logo.png') as ImageProvider,
      child: Container(
        width: 100.0,
        height: 100.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.grey,
            width: 1.0,
          ),
        ),
      ),
    );
  }

  Widget _buildProfileText(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        width: screenWidth,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
