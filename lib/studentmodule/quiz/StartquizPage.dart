import 'package:flutter/material.dart';
import 'package:school_mentor/tutorialButton.dart';
import 'package:school_mentor/studentmodule/quiz/QuizQuestion.dart';
import 'package:school_mentor/studentmodule/quiz/subjectcard.dart';

class StartQuizPage extends StatefulWidget {
  const StartQuizPage({Key? key}) : super(key: key);

  @override
  _StartQuizPageState createState() => _StartQuizPageState();
}

class _StartQuizPageState extends State<StartQuizPage> {
  bool isLoadingSections = false;
  List<Subject> subjects = [
    Subject(
        title: 'Mathematics', description: 'Learn about algebra and calculus'),
    Subject(title: 'Physics', description: 'Understand the laws of nature'),
    Subject(
        title: 'Chemistry',
        description: 'Study chemical reactions and compounds'),
    Subject(title: 'Biology', description: 'Explore the living world'),
    Subject(title: 'History', description: 'Delve into historical events'),
    Subject(
        title: 'Geography',
        description: 'Discover the physical features of Earth'),
    Subject(title: 'English', description: 'Improve your language skills'),
  ];

  List<String> classes = [
    'Grade-1',
    'Grade-2',
    'Grade-3',
    'Grade-4',
    'Grade-5',
  ];

  String selectedClass = 'Grade-1';

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 78, 116, 249),
          centerTitle: true,
          title: const Text(
            'General Quiz',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 78, 116, 249),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.only(top: 5),
                width: width,
                child: Image.asset(
                  'images/Quizpageimg.png',
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.only(left: 15, right: 15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color.fromARGB(255, 255, 255, 255),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 8,
                    ),
                    const TutorialButton(),
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0, right: 8, top: 8),
                      child: Text(
                        'Topic',
                        style: TextStyle(
                          color: Color.fromARGB(255, 33, 132, 148),
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0, right: 8, bottom: 8),
                      child: Text(
                        'Computer Science',
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: 24,
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: _buildTimeAndQuestionbutton(
                              image: 'images/QuizQuestion.png',
                              countNumber: 10),
                        ),
                        const SizedBox(
                          width: 4,
                        ),
                        Expanded(
                          child: _buildTimeAndQuestionbutton(
                              image: 'images/QuizTime.png', countNumber: 04),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 8.0, right: 8, top: 15),
                      child: Text(
                        'Instructions',
                        style: TextStyle(
                          color: Color.fromARGB(255, 33, 132, 148),
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(
                          left: 8.0, right: 8, bottom: 15, top: 10),
                      child: Text(
                        'Any time is a good time for a quiz and even better if that happens to be a football themed quiz!',
                        style: TextStyle(
                          color: Colors.black,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(width / 2.5, 50),
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                side: const BorderSide(
                                    width: 1,
                                    color: Color.fromRGBO(06, 90, 224, 0.2)),
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: const Text(
                              'Cancel',
                              style: TextStyle(
                                  color: Color.fromARGB(255, 78, 116, 249)),
                            )),
                        ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => QuizQuestionPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(width / 2.5, 50),
                              backgroundColor:
                                  const Color.fromRGBO(78, 116, 249, 1),
                              shape: RoundedRectangleBorder(
                                side: const BorderSide(
                                    width: 1,
                                    color: Color.fromRGBO(78, 116, 249, 1)),
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: const Text(
                              'Next',
                              style: TextStyle(color: Colors.white),
                            ))
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeAndQuestionbutton(
      {required String image, required int countNumber}) {
    return Container(
      padding: const EdgeInsets.all(10),
      // margin: const EdgeInsets.only(left: 15, right: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color.fromARGB(255, 239, 238, 252),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(image),
          Text(countNumber.toString()),
          Column(
            children: [
              GestureDetector(
                child: Icon(Icons.arrow_drop_up),
                onTap: () {},
              ),
              GestureDetector(
                child: Icon(Icons.arrow_drop_down),
                onTap: () {},
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String labelTitel,
    required String labelText,
    required String? value,
    required List<DropdownMenuItem<String>> items,
    required Function(String?) onChanged,
    required bool isLoading,
  }) {
    return Container(
      height: 52,
      width: MediaQuery.of(context).size.width * 1.5,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color.fromARGB(150, 255, 255, 255),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 8, left: 15, right: 10, bottom: 10),
          child: isLoading
              ? const CircularProgressIndicator(
              color: Color.fromARGB(255, 93, 216, 208),
                              )
              : DropdownButtonFormField<String>(
                  value: value,
                  isExpanded: true,
                  dropdownColor: const Color.fromARGB(211, 255, 255, 255),
                             decoration: const InputDecoration.collapsed(hintText: ''),

                  style: const TextStyle(
                    fontSize: 18,
                    color: Color.fromARGB(255, 77, 74, 74),
                  ),
                  icon: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Colors.white,
                  ),
                  hint: Text(
                    // Set hint to show when nothing is chosen
                    labelText,
                    style: const TextStyle(
                        fontSize: 18, color: Color.fromARGB(255, 77, 74, 74)),
                  ),
                  items: items,
                  onChanged: items.isNotEmpty ? onChanged : null,
                ),
        ),
      ),
    );
  }
}
