import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/categoryModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/screens/nurtureLab/studentProgress/classwise_assign_course_student_list.dart';
import 'package:caprics/screens/nurtureLab/studentProgress/student_progress_details.dart';
import 'package:caprics/widgets/bottomSheets/assign_to_class.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class Category1 extends StatefulWidget {
  final List<CourseModel> courses;
  final CourseCategoryModel currentCategory;
  const Category1({required this.courses, required this.currentCategory, super.key});

  @override
  State<Category1> createState() => _Category1State();
}

class _Category1State extends State<Category1> {
  late final List<CourseModel> courses;
  late final CourseCategoryModel currentCategory;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    courses = widget.courses;
    currentCategory =widget.currentCategory;
  }
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 8,
      itemExtent: 165,
      itemBuilder: (context, index) {
        return Card(
          surfaceTintColor: Colors.white,
          color: Colors.white,
          elevation: 10,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                flex: 5,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Image.asset('assets/images/course.png', fit: BoxFit.fill,),
                        )
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                            color: appColorYellow
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                          child: Text('Grade 1', style: setTextStyle(10, FontWeight.w500),),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 10,
                      left: 10,
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                            color: const Color.fromRGBO(255, 231, 247, 1)
                        ),
                        child: Row(
                          children: [
                            Container(
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color.fromRGBO(255, 211, 241, 1)
                              ),
                              height: 25,
                              padding: const EdgeInsets.all(5),
                              child: Image.asset('assets/icons/category1.png', fit: BoxFit.fill,),
                            ),
                            const SizedBox(width: 3,),
                            Text(currentCategory.name, style: setTextStyle(10, FontWeight.w500),),
                            const SizedBox(width: 5,)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                flex: 6,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(child: Text('What are things made of', maxLines: 1, overflow: TextOverflow.ellipsis, style: setTextStyle(15, FontWeight.w600),)),
                          const SizedBox(width: 3,),
                          CircularPercentIndicator(
                            radius: 13.0,
                            lineWidth: 3.0,
                            percent: 0.50,
                            center: Text("50%", style: setTextStyle(9, FontWeight.w500, appColorGreen),),
                            progressColor: appColorGreen,
                            backgroundColor: const Color.fromRGBO(155, 155, 155, 1),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(26),
                            color: const Color.fromRGBO(141, 205, 251, 1)
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        child: Text('Physics', style: setTextStyle(12, FontWeight.w500),),
                      ),
                      const SizedBox(height: 5,),
                      Row(
                        children: [
                          SvgPicture.asset('assets/icons/duration.svg', height: 13, color: Colors.black,),
                          Text(' 20 Min', style: setTextStyle(10, FontWeight.w400)),
                          const SizedBox(width: 8,),
                          ImageIcon(const AssetImage('assets/icons/calendarClock.png'), size: 12, color: Colors.black.withOpacity(0.8), ),
                          Text(' Monday - ', style: setTextStyle(10, FontWeight.w400)),
                          Flexible(child: Text(' 2 days ago', style: setTextStyle(10, FontWeight.w400, appColorRed))),
                        ],
                      ),
                      const SizedBox(height: 5,),
                      Wrap(
                        spacing: 5,
                        runSpacing: 5,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(26),
                                    color: appColorRed, // const Color.fromRGBO(141, 205, 251, 1)
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: Text('18', style: setTextStyle(12, FontWeight.w500, Colors.white),),
                              ),
                              const SizedBox(width: 3,),
                              Text('Not Started', style: setTextStyle(10, FontWeight.w600),)
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(26),
                                    color: appColorOrange, // const Color.fromRGBO(141, 205, 251, 1)
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: Text('18', style: setTextStyle(12, FontWeight.w500, Colors.white),),
                              ),
                              const SizedBox(width: 3,),
                              Text('Started', style: setTextStyle(10, FontWeight.w600),)
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(26),
                                    color: appColorGreen, // const Color.fromRGBO(141, 205, 251, 1)
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: Text('18', style: setTextStyle(12, FontWeight.w500, Colors.white),),
                              ),
                              const SizedBox(width: 3,),
                              Text('Completed', style: setTextStyle(10, FontWeight.w600),)
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 5,),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              nextScreen(context, const ClassAssignCourseStudentList());
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.black
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              child: Text('Assign', style: setTextStyle(15, FontWeight.w500, Colors.white),),
                            ),
                          ),
                          const SizedBox(width: 10,),
                          InkWell(
                            onTap: () {
                              nextScreen(context, const StudentProgressViewDetails());
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: appColorYellow
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              child: Text('View Details', style: setTextStyle(15, FontWeight.w500),),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
