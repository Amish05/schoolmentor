// ignore_for_file: use_build_context_synchronously, library_private_types_in_public_api
import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/quiz/schoolQuiz.dart';

class QuizHome extends StatefulWidget {
  const QuizHome({Key? key}) : super(key: key);

  @override
  _QuizHomeState createState() => _QuizHomeState();
}

class _QuizHomeState extends State<QuizHome> {
  @override
  Widget build(BuildContext context) {
    // double width = MediaQuery.of(context).size.width;
    // double height = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: const Text(
            'Quiz',
            style: TextStyle(
              color: Colors.black,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Please Select Quiz Type",
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),
              const SizedBox(
                height: 6,
              ),
              const Text(
                "Discuss current progress, address challenges, and align on next steps for the final year project.",
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 80),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const QuizSchool()),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.only(top: 40, left: 25),
                      height: 180,
                      width: 148,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: const Color.fromARGB(255, 255, 255, 255),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(255, 137, 134, 134)
                                .withOpacity(0.2),
                            spreadRadius: 10,
                            blurRadius: 40,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              color: const Color.fromARGB(255, 93, 216, 208),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color.fromARGB(255, 93, 216, 208)
                                      .withOpacity(0.2),
                                  spreadRadius: 10,
                                  blurRadius: 9,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Image.asset('images/quiz.png'),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          const Text(
                            ' General',
                            style: TextStyle(
                              color: Colors.black,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const QuizSchool()),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.only(top: 40, left: 25),
                      height: 180,
                      width: 148,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: const Color.fromARGB(255, 78, 116, 249),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(255, 78, 116, 249)
                                .withOpacity(0.2),
                            spreadRadius: 10,
                            blurRadius: 40,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              color: const Color.fromARGB(255, 93, 216, 208),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color.fromARGB(255, 93, 216, 208)
                                      .withOpacity(0.2),
                                  spreadRadius: 10,
                                  blurRadius: 9,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Image.asset('images/NoticeBoard.png',
                                color: Colors.white),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          const Text(
                            ' School',
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
