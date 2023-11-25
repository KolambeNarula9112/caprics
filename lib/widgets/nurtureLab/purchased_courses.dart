import 'package:flutter/material.dart';

class PurchasedCourses extends StatefulWidget {
  const PurchasedCourses({super.key});

  @override
  State<PurchasedCourses> createState() => _PurchasedCoursesState();
}

class _PurchasedCoursesState extends State<PurchasedCourses> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Text('Purchased Courses')
        ],
      ),
    );
  }
}
