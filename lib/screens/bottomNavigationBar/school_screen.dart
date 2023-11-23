import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/school/empty_school_tab.dart';
import 'package:caprics/screens/school/school_data.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class SchoolScreen extends StatefulWidget {
  const SchoolScreen({super.key});

  @override
  State<SchoolScreen> createState() => _SchoolScreenState();
}

class _SchoolScreenState extends State<SchoolScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SchoolData(),
        // child: EmptySchoolTab()
      ),
    );
  }
}
