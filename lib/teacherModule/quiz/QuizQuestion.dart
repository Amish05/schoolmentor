import 'package:flutter/material.dart';
import 'package:school_mentor/teacherModule/quiz/ContDownTimer.dart';
import 'package:school_mentor/teacherModule/quiz/ResultPage.dart';
import 'package:school_mentor/teacherModule/quiz/question.dart';
import 'package:school_mentor/roundButton.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  final int currentQuestion;
  final int totalQuestions;

  const CustomAppBar({super.key, 
    required this.currentQuestion,
    required this.totalQuestions,
  });

  @override
  _CustomAppBarState createState() => _CustomAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF5277FF),
      centerTitle: true,
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildIconWithNumber(
              const Icon(Icons.person_outline_rounded, color: Colors.white),
              widget.currentQuestion.toString(),
              const Color.fromARGB(172, 186, 214, 237)),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: LinearProgressIndicator(
                value: widget.currentQuestion / widget.totalQuestions,
                backgroundColor: Colors.white24,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
          ),
          _buildIconWithNumber(
              const ImageIcon(AssetImage('images/puzzle.png'),
                  color: Colors.white),
              widget.totalQuestions.toString(),
              const Color.fromRGBO(255, 155, 87, 1)),
        ],
      ),
    );
  }

  Widget _buildIconWithNumber(
      Widget icon, String number, Color backgroundColor) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: backgroundColor,
      ),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 4),
          Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class QuizQuestionPage extends StatefulWidget {
  const QuizQuestionPage({Key? key}) : super(key: key);

  @override
  _QuizQuestionPageState createState() => _QuizQuestionPageState();
}

class _QuizQuestionPageState extends State<QuizQuestionPage> {
  List<Question> questions = [
    Question(
      questionText: "What is the color of an orange?",
      answers: ["Red", "Yellow", "Orange", "Blue"],
      correctAnswerIndex: 2,
    ),
    Question(
      questionText: "What is the capital of France?",
      answers: ["London", "Berlin", "Madrid", "Paris"],
      correctAnswerIndex: 3,
    ),
    Question(
      questionText: "Which planet is known as the Red Planet?",
      answers: ["Earth", "Mars", "Jupiter", "Saturn"],
      correctAnswerIndex: 1,
    ),
    Question(
      questionText: "What is the largest mammal in the world?",
      answers: ["Elephant", "Blue Whale", "Great White Shark", "Giraffe"],
      correctAnswerIndex: 1,
    ),
    Question(
      questionText: "Who wrote 'To Kill a Mockingbird'?",
      answers: [
        "Harper Lee",
        "Mark Twain",
        "Ernest Hemingway",
        "F. Scott Fitzgerald"
      ],
      correctAnswerIndex: 0,
    ),
    Question(
      questionText: "What is the square root of 64?",
      answers: ["6", "7", "8", "9"],
      correctAnswerIndex: 2,
    ),
    Question(
      questionText: "Which element has the chemical symbol 'O'?",
      answers: ["Gold", "Oxygen", "Osmium", "Oganesson"],
      correctAnswerIndex: 1,
    ),
    Question(
      questionText: "In which year did World War II end?",
      answers: ["1943", "1944", "1945", "1946"],
      correctAnswerIndex: 2,
    ),
    Question(
      questionText: "Who painted the Mona Lisa?",
      answers: [
        "Vincent van Gogh",
        "Pablo Picasso",
        "Leonardo da Vinci",
        "Claude Monet"
      ],
      correctAnswerIndex: 2,
    ),
    Question(
      questionText: "Which gas do plants absorb from the atmosphere?",
      answers: ["Oxygen", "Hydrogen", "Carbon Dioxide", "Nitrogen"],
      correctAnswerIndex: 2,
    ),
  ];

  int currentQuestionIndex = 0;
  int selectedAnswerIndex = -1;
  bool isAnswered = false;
  int score = 0;
  bool showCorrectAnswer = false;
  int skippedQuestions = 0;
  int incorrectAnswers = 0;
  List<double> accuracies = [];

  @override
  void initState() {
    super.initState();
    accuracies = List<double>.filled(questions.length, 0.0);
  }

  void _calculateAccuracies() {
    if (isAnswered) {
      accuracies[currentQuestionIndex] =
          (questions[currentQuestionIndex].correctAnswerIndex ==
                  selectedAnswerIndex)
              ? (score / getTotalQuestions() * 100.0)
              : (getTotalQuestions() - score) / getTotalQuestions() * 100.0;
    }
  }

  int getTotalQuestions() {
    return questions.length;
  }

  int getScore() {
    return score;
  }

  int getskippedQuestions() {
    return skippedQuestions;
  }

  int getincorrectAnswers() {
    return incorrectAnswers;
  }

  void _nextQuestion() {
    setState(() {
      if (!isAnswered) {
        skippedQuestions++;
        accuracies[currentQuestionIndex] = 0.0;
      }
      _calculateAccuracies();

      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
      } else {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ResultPage(
              questions: questions,
              accuracies: accuracies,
              score: score,
              totalQuestions: questions.length,
              correctAnswers: score,
              skippedQuestions: skippedQuestions,
              incorrectAnswers: incorrectAnswers,
              completionPercentage:
                  (score + incorrectAnswers + skippedQuestions) /
                      questions.length,
            ),
          ),
        );
      }

      // Reset for the next question
      isAnswered = false;
      selectedAnswerIndex = -1;
      showCorrectAnswer = false;
    });
  }

  void _checkAnswer(int selectedIndex) {
    setState(() {
      if (selectedIndex == questions[currentQuestionIndex].correctAnswerIndex) {
        score++;
      } else {
        incorrectAnswers++;
      }
      showCorrectAnswer = true;
      selectedAnswerIndex = selectedIndex;
      isAnswered = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF5277FF),
      appBar: CustomAppBar(
        currentQuestion: currentQuestionIndex + 1,
        totalQuestions: questions.length,
      ),
      body: Container(
        margin: const EdgeInsets.only(left: 15, right: 15, top: 20, bottom: 20),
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
              height: 30,
            ),
            Center(
              child: SizedBox(
                width: 64,
                height: 64,
                child: CountdownTimer(
                  questions: questions,
                  initialTime: questions.length * 10,
                  getTotalQuestions: getTotalQuestions,
                  getScore: getScore,
                  skippedQuestions: getskippedQuestions,
                  incorrectAnswers: getincorrectAnswers,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'QUESTION ${currentQuestionIndex + 1} OF ${questions.length}',
                style: const TextStyle(
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    color: Color.fromRGBO(133, 132, 148, 1)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16.0, right: 16),
              child: Text(
                questions[currentQuestionIndex].questionText,
                style: const TextStyle(
                    fontSize: 20,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    color: Colors.black),
              ),
            ),
            Expanded(
              child: ListView(
                children: questions[currentQuestionIndex]
                    .answers
                    .asMap()
                    .entries
                    .map((entry) {
                  int idx = entry.key;
                  String answer = entry.value;
                  return GestureDetector(
                    onTap: () {
                      if (!isAnswered) {
                        setState(() {
                          selectedAnswerIndex = idx;
                          isAnswered = true;
                          _checkAnswer(idx);
                        });
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 16.0),
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.0),
                        color: selectedAnswerIndex == idx
                            ? (idx ==
                                    questions[currentQuestionIndex]
                                        .correctAnswerIndex
                                ? const Color.fromRGBO(
                                    83, 223, 131, 1) // Correct answer color
                                : Colors.white) // Wrong answer color
                            : (showCorrectAnswer &&
                                    idx ==
                                        questions[currentQuestionIndex]
                                            .correctAnswerIndex)
                                ? const Color.fromRGBO(
                                    83, 223, 131, 1) // Correct answer color
                                : Colors.white, // Default color
                        border: Border.all(
                          color: selectedAnswerIndex == idx
                              ? (idx ==
                                      questions[currentQuestionIndex]
                                          .correctAnswerIndex
                                  ? const Color.fromRGBO(83, 223, 131,
                                      1) // Correct answer border color
                                  : Colors.red) // Wrong answer border color
                              : (showCorrectAnswer &&
                                      idx ==
                                          questions[currentQuestionIndex]
                                              .correctAnswerIndex)
                                  ? const Color.fromRGBO(
                                      83, 223, 131, 1) // Correct answer color
                                  : Colors.grey, // Default border color
                          width: selectedAnswerIndex == idx ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(answer,
                                style: const TextStyle(
                                    fontSize: 18, color: Colors.black)),
                          ),
                          if (isAnswered &&
                              (selectedAnswerIndex == idx ||
                                  idx ==
                                      questions[currentQuestionIndex]
                                          .correctAnswerIndex))
                            Icon(
                              idx ==
                                      questions[currentQuestionIndex]
                                          .correctAnswerIndex
                                  ? Icons.check // Correct answer icon
                                  : Icons.close, // Wrong answer icon
                              color: idx ==
                                      questions[currentQuestionIndex]
                                          .correctAnswerIndex
                                  ? Colors.white // Correct answer icon color
                                  : Colors.red, // Wrong answer icon color
                            ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 18, right: 18, bottom: 20),
              child: Center(
                child: RoundedButton(
                  textColor: Colors.white,
                  color: const Color.fromARGB(255, 78, 116, 249),
                  text: 'Next',
                  onPressed: _nextQuestion, // Enable the button regardless
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
