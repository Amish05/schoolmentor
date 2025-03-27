import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/quiz/ReviewQuizPage.dart';
import 'package:school_mentor/principalModule/quiz/StartquizPage.dart';
import 'package:school_mentor/principalModule/quiz/graph.dart';
import 'package:school_mentor/principalModule/quiz/question.dart';

class ResultPage extends StatelessWidget {
  final List<double> accuracies;
  final List<Question> questions;
  final int score;
  final int totalQuestions;
  final int correctAnswers;
  final int skippedQuestions;
  final int incorrectAnswers;
  final double completionPercentage;

  const ResultPage({super.key, 
    required this.questions,
    required this.accuracies,
    required this.score,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.skippedQuestions,
    required this.incorrectAnswers,
    required this.completionPercentage,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const StartQuizPage()),
            );
          },
        ),
        title: const Text('Good Job!',
            style: TextStyle(
                fontSize: 24,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                color: Colors.black)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                width: width / 1.4,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(255, 143, 162, 1),
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Image.asset('images/trophy.png'),
                    const SizedBox(height: 16),
                    Text(
                      'You get +$score Quiz Points',
                      style: const TextStyle(
                          fontSize: 16,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          color: Color.fromRGBO(255, 255, 255, 1)),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color.fromARGB(133, 255, 255, 255),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ReviewQuizPage(
                                      skippedQuestions: skippedQuestions,
                                      questions: questions,
                                    )));
                      },
                      child: const Text(
                        "Check Answer's",
                        style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            color: Color.fromRGBO(255, 255, 255, 1)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text(
                  'Accuration Answer',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      color: Color.fromRGBO(133, 132, 148, 1)),
                ),
                const SizedBox(height: 20),
                CustomPaint(
                  size: Size(width, 100),
                  painter: AccuracyGraphPainter(accuracies: accuracies),
                ),
                const SizedBox(height: 45),
                _buildAnswerStats(),
                const SizedBox(height: 16),
              ]),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(78, 116, 249, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: EdgeInsets.symmetric(
                          horizontal: width / 3.5, vertical: 16),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      MaterialPageRoute(builder: (context) => const StartQuizPage());
                    },
                    child: const Text('Done',
                        style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            color: Color.fromRGBO(255, 255, 255, 1))),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color.fromARGB(225, 214, 208, 208),
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(
                          20), // Optional: For rounded corners
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.share_outlined,
                          color: Color.fromRGBO(78, 116, 249, 1)),
                      onPressed: () {
                        // TODO: Implement Share functionality
                      },
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnswerStats() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildAnswerStat('CORRECT ANSWER', '$correctAnswers questions'),
            _buildAnswerStat('COMPLETION\t\t\t\t\t\t\t\t\t\t\t\t\t\t',
                '${(completionPercentage * 100).toStringAsFixed(0)}%'),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildAnswerStat('SKIPPED', '$skippedQuestions'),
            _buildAnswerStat('INCORRECT ANSWER', '$incorrectAnswers'),
          ],
        ),
      ],
    );
  }

  Widget _buildAnswerStat(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
              fontSize: 12,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              color: Color.fromRGBO(133, 132, 148, 1)),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
              fontSize: 20,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              color: Color.fromRGBO(12, 9, 42, 1)),
        ),
      ],
    );
  }
}
