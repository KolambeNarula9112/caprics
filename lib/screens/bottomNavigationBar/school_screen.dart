import 'package:caprics/colors/colors.dart';
import 'package:caprics/dummyData/dummy_data.dart';
import 'package:caprics/screens/school/my_classes_view_all.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/courses_horizontal_grid.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/student_grades_card_grid.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class SchoolScreen extends StatefulWidget {
  const SchoolScreen({super.key});

  @override
  State<SchoolScreen> createState() => _SchoolScreenState();
}

class _SchoolScreenState extends State<SchoolScreen> {
  final schoolData = DummyData.dummySchool;

  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                const SizedBox(height: 206,),
                RichText(
                  text: TextSpan(
                      text: 'Welcome to\n',
                      style: setTextStyle(25, FontWeight.w400, appColorBlack.withOpacity(0.5)),
                      children:[
                        TextSpan(
                          text: 'School',
                          style: setTextStyle(50, FontWeight.w600, appColorBlack.withOpacity(0.5)),
                        )
                      ]
                  ),
                ),
                ElevatedButton(
                    onPressed: () {
                      Constants.singOut(context);
                    },
                    child: Text('Sign Out')
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

}
