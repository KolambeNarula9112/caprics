import 'package:flutter/material.dart';

class ClassroomActivity extends StatefulWidget {
  const ClassroomActivity({super.key});

  @override
  State<ClassroomActivity> createState() => _ClassroomActivityState();
}

class _ClassroomActivityState extends State<ClassroomActivity> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Classroom Activity')
      ],
    );
  }
}
