import 'package:flutter/material.dart';

class ViewSyllabus extends StatefulWidget {
  const ViewSyllabus({super.key});

  @override
  State<ViewSyllabus> createState() => _ViewSyllabusState();
}

class _ViewSyllabusState extends State<ViewSyllabus> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            'View',
            style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color.fromARGB(255, 51, 51, 51)),
          ),
        ),
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('images/clipboard-close.png'),
              const Text('Woops',
                  style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black)),
              const Text('Today Schedule Not Found',
                  style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}
