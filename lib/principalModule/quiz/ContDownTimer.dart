// ignore_for_file: unused_field

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:school_mentor/principalModule/quiz/question.dart';
import 'ResultPage.dart';

class CountdownTimer extends StatefulWidget {
  final int initialTime;
  final Function getTotalQuestions;
  final Function getScore;
  final Function skippedQuestions;
  final Function incorrectAnswers;
  final List<Question> questions;

  const CountdownTimer({
    Key? key,
    required this.questions,
    required this.incorrectAnswers,
    required this.skippedQuestions,
    required this.initialTime,
    required this.getTotalQuestions,
    required this.getScore,
  }) : super(key: key);

  @override
  _CountdownTimerState createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  int _remainingTime = 0;
  Timer? _timer;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _remainingTime = widget.initialTime;
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (_remainingTime > 0) {
        setState(() {
          _remainingTime--;
        });
      } else {
        _timer?.cancel();

        setState(() {
          _isCompleted = true;
        });

        Future.delayed(const Duration(milliseconds: 100), () {
          int totalQuestions = widget.getTotalQuestions();
          int score = widget.getScore();
          int skippedQuestions = widget.skippedQuestions();
          int incorrectAnswers = widget.incorrectAnswers();
          List<double> accuracies = [75, 85, 60, 90, 80]; // Example accuracies

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ResultPage(
                questions: widget.questions,
                accuracies: accuracies,
                score: score,
                totalQuestions: totalQuestions,
                correctAnswers: score,
                skippedQuestions: skippedQuestions,
                incorrectAnswers: incorrectAnswers,
                completionPercentage: score / totalQuestions,
              ),
            ),
          );
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double progress = _remainingTime / widget.initialTime;

    String formattedTime = _remainingTime.toString();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomPaint(
          size: const Size(64, 64),
          painter: CountdownPainter(progress),
          child: Center(
            child: Text(
              formattedTime,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
                fontSize: 24,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CountdownPainter extends CustomPainter {
  final double progress;

  CountdownPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    Paint fillPaint = Paint()
      ..color = const Color.fromRGBO(255, 143, 162, 1)
      ..style = PaintingStyle.fill;

    Paint backgroundPaint = Paint()
      ..color = const Color.fromRGBO(255, 204, 213, 1)
      ..style = PaintingStyle.fill;

    double sweepAngle = 2 * 3.141592653589793 * progress;

    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width / 2,
      backgroundPaint,
    );

    canvas.drawArc(
      Rect.fromCircle(
          center: Offset(size.width / 2, size.height / 2),
          radius: size.width / 2),
      -3.141592653589793 / 2,
      sweepAngle,
      true,
      fillPaint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
