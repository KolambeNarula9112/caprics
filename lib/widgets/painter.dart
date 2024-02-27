import 'package:flutter/material.dart';

class CurvedPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double width = size.width;
    final double height = size.height;
    var paint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 15;

    var path = Path();

    path
      ..moveTo(16, 0)
      ..lineTo(15, 0)
      ..lineTo(20, -8)
      ..lineTo(25, 0)
      ..lineTo(width - 16, 0)
      ..arcToPoint(Offset(width, 16), radius: Radius.circular(16))
      ..lineTo(width, height - 16)
      ..arcToPoint(Offset(width - 16, height), radius: Radius.circular(16))
      ..lineTo(16, height)
      ..arcToPoint(Offset(0, height - 16), radius: Radius.circular(16))
      ..lineTo(0, 16)
      ..arcToPoint(Offset(16, 0), radius: Radius.circular(16));

    // path.moveTo(0, size.height * 0.7);
    // // path.quadraticBezierTo(0, size.height*0.7, size.width*0.4, size.height*0.8);
    // path.quadraticBezierTo(size.width * 0.25, size.height * 0.7,
    //     size.width * 0.5, size.height * 0.8);
    // path.quadraticBezierTo(size.width * 0.75, size.height * 0.9,
    //     size.width * 1.0, size.height * 0.8);
    // path.lineTo(size.width, size.height);
    // path.lineTo(0, size.height);

    // Rect rect = Rect.fromLTRB(20, -10, 300, 20);
    // canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(16)), paint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}