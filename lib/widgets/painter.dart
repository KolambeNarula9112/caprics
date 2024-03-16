import 'package:flutter/material.dart';

class MediaBottomSheetPainter extends CustomPainter {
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
      ..lineTo(20, -10)
      ..lineTo(25, 0)
      ..lineTo(width - 16, 0)
      ..arcToPoint(Offset(width, 16), radius: Radius.circular(16))
      ..lineTo(width, height - 16)
      ..arcToPoint(Offset(width - 16, height), radius: Radius.circular(16))
      ..lineTo(16, height)
      ..arcToPoint(Offset(0, height - 16), radius: Radius.circular(16))
      ..lineTo(0, 16)
      ..arcToPoint(Offset(16, 0), radius: Radius.circular(16));

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

class CategorySelectorPainter extends CustomPainter {

  Color color;

  CategorySelectorPainter({
    required this.color
  });

  @override
  void paint(Canvas canvas, Size size) {
    const double width = 110;
    const double height = 80;
    var paint = Paint()
      ..color = color
      ..strokeWidth = 15;


    Path path = Path();
    path.moveTo(width*0.2908223,height*-0.0016284);
    path.cubicTo(width*0.41276,height*0.0255059,width*0.50,height*0.0957987,width*0.57455,height*0.3866107);
    path.cubicTo(width*0.57455,height*0.5472965,width*0.498271,height*0.7812570,width*0.2920000,height*0.7830367);
    // path.cubicTo(width*0.4127616,height*0.0255059,width*0.5312632,height*0.0957987,width*0.5827036,height*0.3866107);
    // path.cubicTo(width*0.5831779,height*0.5472965,width*0.498271,height*0.7812570,width*0.2931502,height*0.7830367);
    path.cubicTo(width*0.1759379,height*0.7840536,width*-0.0002294,height*0.6674125,width*-0.0010434,height*0.3916907);
    path.cubicTo(width*-0.0015085,height*0.2341353,width*0.0857226,height*0.0001511,width*0.2908223,height*-0.0016284);
    path.close();

    // var path = Path();
    // path.moveTo(24.4701,0.00365897);
    // path.cubicTo(30.943,0.124486,36.6806,3.62251,41.2565,8.19868);
    // path.cubicTo(45.8302,12.7727,49.4086,18.5064,49.4373,24.9723);
    // path.cubicTo(49.4661,31.4625,46.0441,37.3519,41.4061,41.8955);
    // path.cubicTo(36.8187,46.3896,30.8929,49.2942,24.4701,49.4315);
    // path.cubicTo(17.9087,49.5716,11.434,47.273,6.79412,42.635);
    // path.cubicTo(2.15492,37.9977,-0.0461094,31.5291,0.000731846,24.9723);
    // path.cubicTo(0.0472238,18.4644,2.48781,12.2099,7.04469,7.56006);
    // path.cubicTo(11.6501,2.86066,17.8889,-0.119191,24.4701,0.00365897);
    // path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}