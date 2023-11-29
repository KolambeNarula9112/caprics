import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/courses_horizontail_grid.dart';
import 'package:caprics/screens/nurtureLab/lesson_plan_overview.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/student_class_cards_grid.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AssignedCourses extends StatefulWidget {
  const AssignedCourses({super.key});

  @override
  State<AssignedCourses> createState() => _AssignedCoursesState();
}

class _AssignedCoursesState extends State<AssignedCourses> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 30,),
          Row(
            // spacing: 10,
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 20,
                child: GestureDetector(
                  onTap: () {
                    nextScreen(context, const LessonPlanOverview());
                  },
                  child: Container(
                    // width: double.maxFinite,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: appColorCream
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                            width: 25,
                            child: Image.asset('assets/images/LPO.png',)),
                        const Flexible(child: SizedBox(width: 8,)),
                        Text('Lesson Plan Overview', style: setTextStyle(13, FontWeight.w600),)
                      ],
                    ),
                  ),
                ),
              ),
              const Expanded(
                  flex: 1,
                  child: SizedBox()),
              Expanded(
                flex: 20,
                child: GestureDetector(
                  onTap: () {

                  },
                  child: Container(
                    // width: double.maxFinite,
                    alignment: AlignmentDirectional.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: appColorCream
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                            width: 25,
                            child: Image.asset('assets/images/UP.png',)),
                        const Flexible(child: SizedBox(width: 8,)),
                        Text('Update Progress', style: setTextStyle(13, FontWeight.w600),)
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
          const SizedBox(height: 20,),
          Text('Course Category', style: setTextStyle(20, FontWeight.w600),),
          const SizedBox(height: 20,),
          GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 4.0
              ),
              itemCount: 5,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: getBGColor(index),
                    borderRadius: BorderRadius.circular(10)
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      ImageIcon(
                        const AssetImage('assets/icons/category1.png'),
                        color: getIconColor(index),
                      ),
                      const Flexible(child: SizedBox(width: 8,)),
                      Text('Category ${index+1}', style: setTextStyle(16, FontWeight.w600),)
                    ],
                  ),
                );
              }
          ),
          const SizedBox(height: 20,),
          CoursesHorizontalGrid(title: 'Recent Courses', onTap: (){}),
          const SizedBox(height: 20,),
          StudentClassCardsGrid(title: 'Student Progress', onTap: () {}),

        ],
      ),
    );
  }

  getBGColor(index) {
    Color color = Colors.black;
    switch(index%4) {
      case 0: color = category1Light;
              break;
      case 1: color = category2Light;
      break;
      case 2: color = category3Light;
      break;
      case 3: color = category4Light;
      break;
    }
    return color;
  }

  getIconColor(index) {
    Color color = Colors.black;
    switch(index%4) {
      case 0: color = category1Dark;
      break;
      case 1: color = category2Dark;
      break;
      case 2: color = category3Dark;
      break;
      case 3: color = category4Dark;
      break;
    }
    return color;
  }
}
