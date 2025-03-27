import 'package:flutter/material.dart';
import 'package:school_mentor/tutorialButton.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'Notifications',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                  padding: EdgeInsets.only(left: 20.0, right: 20),
                  child: TutorialButton()),
              const Padding(
                padding: EdgeInsets.only(left: 20.0, bottom: 8),
                child: Text(
                  'Today',
                  style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      color: Color.fromARGB(255, 3, 3, 3)),
                ),
              ),
              NotificationsList(),
            ],
          ),
        ),
      ),
    );
  }
}

class NotificationsList extends StatelessWidget {
  final List<Map<String, String>> notifications = List.generate(5, (index) {
    return {
      'title': 'Leave Application IV',
      'subtitle': 'Yousaf has sent a leave application',
      'time': '07:40PM',
    };
  });

  NotificationsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return NotificationTile(
          title: notification['title']!,
          subtitle: notification['subtitle']!,
          time: notification['time']!,
        );
      },
    );
  }
}

class NotificationTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;

  const NotificationTile({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.time,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      margin: const EdgeInsets.symmetric(vertical: 2.0),
      color: Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
        leading: Container(
          width: 48, // Fixed width for the leading widget
          height: 48, // Fixed height for the leading widget
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              color: Color.fromRGBO(149, 134, 251, 1),
              image: DecorationImage(
                  image: AssetImage("images/notificationpng.png"),
                  fit: BoxFit.scaleDown)),
        ),
        title: Text(
          title,
          style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: Color.fromARGB(255, 0, 0, 0)),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: Colors.grey),
        ),
        trailing: Text(
          time,
          style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: Color.fromRGBO(93, 216, 208, 1)),
        ),
      ),
    );
  }
}
