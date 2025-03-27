// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/quiz/StartquizPage.dart';

class Subject {
  final String title;
  final String description;

  Subject({required this.title, required this.description});
}

class SubjectCard extends StatefulWidget {
  final List<Subject> subjectName;

  const SubjectCard({
    Key? key,
    required this.subjectName,
  }) : super(key: key);

  @override
  _SubjectCardState createState() => _SubjectCardState();
}

class _SubjectCardState extends State<SubjectCard> {
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    const selectedColor = Color.fromRGBO(236, 176, 205, 1);
    const defaultColor = Color.fromRGBO(255, 255, 255, 1);

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView.builder(
          itemCount: widget.subjectName.length,
          itemBuilder: (context, index) {
            final bool isSelected = selectedIndex == index;
            final Color cardColor = isSelected ? selectedColor : defaultColor;
            final Color textColor = isSelected ? Colors.white : Colors.black;
            final Color minicontainerColor = isSelected
                ? Colors.black
                : const Color.fromARGB(255, 244, 245, 246);

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
                Future.delayed(const Duration(milliseconds: 100), () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const StartQuizPage(),
                    ),
                  );
                });
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 8),
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: cardColor,
                ),
                child: Row(
                  children: [
                    Container(
                      height: 60,
                      width: 52,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: minicontainerColor),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.all(8),
                      child: Center(
                        child: Text(
                          (index + 1) < 10
                              ? '0${index + 1}'
                              : (index + 1).toString(),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                            color: textColor,
                          ),
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.subjectName[index].title,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                            color: textColor,
                          ),
                        ),
                        // Uncomment the following lines if you want to display the description as well
                        // Text(
                        //   widget.subjectName[index].description,
                        //   style: const TextStyle(
                        //     fontFamily: 'Poppins',
                        //     fontWeight: FontWeight.w400,
                        //     fontSize: 16,
                        //     color: Color.fromRGBO(255, 255, 255, 1),
                        //   ),
                        // )
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
