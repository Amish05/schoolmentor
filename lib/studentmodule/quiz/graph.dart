import 'package:flutter/material.dart';

class AccuracyGraphPainter extends CustomPainter {
  final List<double> accuracies;

  AccuracyGraphPainter({required this.accuracies});

  @override
  void paint(Canvas canvas, Size size) {
    double spacing = size.width / (accuracies.length - 1);

    // Draw shadow path
    Paint shadowPaint = Paint()
      ..color = const Color.fromRGBO(78, 116, 249, 1).withOpacity(0.8)
      ..strokeWidth = 6.0
      ..style = PaintingStyle.stroke
      ..maskFilter =
          const MaskFilter.blur(BlurStyle.normal, 8.0); // Shadow blur

    Path shadowPath = Path();
    shadowPath.moveTo(0, size.height - accuracies[0] / 100 * size.height + 5);

    for (int i = 1; i < accuracies.length; i++) {
      shadowPath.lineTo(
        i * spacing,
        size.height - accuracies[i] / 100 * size.height + 5,
      );
    }

    canvas.drawPath(shadowPath, shadowPaint);

    // Draw main path
    Paint paint = Paint()
      ..color = const Color.fromRGBO(78, 116, 249, 1)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    Path path = Path();
    path.moveTo(0, size.height - accuracies[0] / 100 * size.height);

    for (int i = 1; i < accuracies.length; i++) {
      path.lineTo(i * spacing, size.height - accuracies[i] / 100 * size.height);
    }

    canvas.drawPath(path, paint);

    // Draw question numbers below the graph
    for (int i = 0; i < accuracies.length; i++) {
      TextSpan span = TextSpan(
        style: const TextStyle(
          color: Color.fromRGBO(2, 9, 42, 1),
          fontSize: 14,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w500,
        ),
        text: (i + 1).toString(),
      );
      TextPainter tp = TextPainter(
        text: span,
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      double xOffset = i * spacing - tp.width / 2;
      double yOffset = size.height + 5; // Adjust Y offset for spacing
      tp.paint(canvas, Offset(xOffset, yOffset));
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
