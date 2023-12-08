import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/screens/nurtureLab/courseCategory/category_details.dart';
import 'package:caprics/screens/nurtureLab/updateProgress/update_progress.dart';
import 'package:caprics/services/nurtureLab/get_categories.dart';
import 'package:caprics/services/nurtureLab/get_grades.dart';
import 'package:caprics/widgets/courses_horizontal_grid.dart';
import 'package:caprics/screens/nurtureLab/lessonPlanOverview/lesson_plan_overview.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/student_class_cards_grid.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class AssignedCourses extends StatefulWidget {
  const AssignedCourses({super.key});

  @override
  State<AssignedCourses> createState() => _AssignedCoursesState();
}

class _AssignedCoursesState extends State<AssignedCourses> {
  late Future getCategoriesApiCall;
  late Future getGradesApiCall;

  @override
  void initState() {
    super.initState();
    getCategoriesApiCall = getCategories(context);
    getGradesApiCall = getGrades(context);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    nextScreen(context, const LessonPlanOverview());
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: appColorCream,
                      boxShadow: [
                        BoxShadow(
                            color: Colors.grey.withOpacity(0.4),
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: const Offset(0, 2))
                      ],
                    ),
                    padding:
                        const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                            width: 24,
                            child: Image.asset(
                              'assets/icons/LPO.png',
                            )),
                        const Flexible(
                            child: SizedBox(
                          width: 5,
                        )),
                        Flexible(
                            child: Text(
                          'Lesson Plan Overview',
                          style: setTextStyle(13, FontWeight.w600),
                        ))
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      nextScreen(context, const UpdateProgress());
                    },
                    child: Container(
                      // width: double.maxFinite,
                      alignment: AlignmentDirectional.center,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: appColorCream,
                          boxShadow: [
                            BoxShadow(
                                color: Colors.grey.withOpacity(0.4),
                                blurRadius: 10,
                                spreadRadius: 2,
                                offset: const Offset(0, 2))
                          ]),
                      padding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 8),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                              width: 20,
                              height: 24,
                              child: Image.asset(
                                'assets/icons/UP.png',
                              )),
                          const Flexible(
                              child: SizedBox(
                            width: 8,
                          )),
                          Text(
                            'Update Progress',
                            style: setTextStyle(13, FontWeight.w600),
                            overflow: TextOverflow.ellipsis,
                          )
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            Text(
              'Course Category',
              style: setTextStyle(20, FontWeight.w600),
            ),
            const SizedBox(
              height: 20,
            ),
            FutureBuilder(
                future: getCategoriesApiCall,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const Center(
                      child: Text('Failed to load categories!'),
                    );
                  } else if (!snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } else {
                    AssignedCoursesAllCategoriesModel
                        assignedCoursesAllCategoriesModel = snapshot.data;
                    List<CourseCategoryModel> categories =
                        assignedCoursesAllCategoriesModel
                            .bundle.courseCategoryIds;
                    return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 20,
                                mainAxisSpacing: 20,
                                childAspectRatio: 4.0),
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          var code =
                              '0xff${categories[index].colorCode.substring(1)}';
                          return GestureDetector(
                            onTap: () {
                              nextScreen(
                                  context,
                                  CategoryDetails(
                                    courses: assignedCoursesAllCategoriesModel.bundle.courses,
                                    categoryId: categories[index].id,
                                    categoryName: categories[index].name,
                                  ),
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: /*Color(int.parse(code)),*/
                                      getBGColor(index),
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.grey.withOpacity(0.4),
                                        blurRadius: 10,
                                        spreadRadius: 1,
                                        offset: const Offset(0, 2))
                                  ]),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Row(
                                children: [
                                  ImageIcon(
                                    const AssetImage(
                                        'assets/icons/category1.png'),
                                    color: getIconColor(index),
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Flexible(
                                      child: Text(
                                    categories[index].name,
                                    style: setTextStyle(16, FontWeight.w600),
                                    overflow: TextOverflow.ellipsis,
                                  ))
                                ],
                              ),
                            ),
                          );
                        });
                  }
                }),
            const SizedBox(
              height: 20,
            ),
            CoursesHorizontalGrid(title: 'Recent Courses', onTap: () {}),
            const SizedBox(
              height: 20,
            ),
            StudentClassCardsGrid(title: 'Student Progress', onTap: () {}),
          ],
        ),
      ),
    );
  }

  getBGColor(index) {
    Color color = Colors.black;
    switch (index % 4) {
      case 0:
        color = category1Light;
        break;
      case 1:
        color = category2Light;
        break;
      case 2:
        color = category3Light;
        break;
      case 3:
        color = category4Light;
        break;
    }
    return color;
  }

  getIconColor(index) {
    Color color = Colors.black;
    switch (index % 4) {
      case 0:
        color = category1Dark;
        break;
      case 1:
        color = category2Dark;
        break;
      case 2:
        color = category3Dark;
        break;
      case 3:
        color = category4Dark;
        break;
    }
    return color;
  }
}
