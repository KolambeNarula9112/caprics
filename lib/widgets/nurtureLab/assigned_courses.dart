import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/screens/nurtureLab/courseCategory/category_details.dart';
import 'package:caprics/screens/nurtureLab/updateProgress/update_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/get_categories.dart';
import 'package:caprics/widgets/courses_horizontal_grid.dart';
import 'package:caprics/screens/nurtureLab/lessonPlanOverview/lesson_plan_overview.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/student_grades_card_grid.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

import '../../models/categoryModels/course.dart';
import '../../utility/constants.dart';

class AssignedCourses extends StatefulWidget {
  final String currentBranchId;

  const AssignedCourses(this.currentBranchId, {super.key});

  @override
  State<AssignedCourses> createState() => _AssignedCoursesState();
}

class _AssignedCoursesState extends State<AssignedCourses> {
  late Future getCategoriesApiCall;
  bool categoriesFetched = false;
  // List<CourseModel> lessonPlanCategoryCoursesList = [];
  CourseCategoryModel? lessonPlanCategory;
  List<CourseCategoryModel> categories = [];
  List<CourseModel> courses = [];

  @override
  void initState() {
    super.initState();
    getCategoriesApiCall = getCategories(context);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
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
                  List<AssignedCoursesAllCategoriesModel>
                      assignedCoursesAllCategoriesModel = snapshot.data;
                  categories = [];
                  List uniqueCategories = [];
                  courses = [];
                  for (int i = 0;
                      i < assignedCoursesAllCategoriesModel.length;
                      i++) {
                    for (int j = 0;
                        j <
                            assignedCoursesAllCategoriesModel[i]
                                .bundle
                                .courseCategoryIds
                                .length;
                        j++) {
                      if (!categories.contains(
                              assignedCoursesAllCategoriesModel[i]
                                  .bundle
                                  .courseCategoryIds[j]) &&
                          !uniqueCategories.contains(
                              assignedCoursesAllCategoriesModel[i]
                                  .bundle
                                  .courseCategoryIds[j]
                                  .id)) {
                        categories.add(assignedCoursesAllCategoriesModel[i]
                            .bundle
                            .courseCategoryIds[j]);
                        uniqueCategories.add(
                            assignedCoursesAllCategoriesModel[i]
                                .bundle
                                .courseCategoryIds[j]
                                .id);
                      }
                      if (assignedCoursesAllCategoriesModel[i]
                              .bundle
                              .courseCategoryIds[j]
                              .name
                              .toLowerCase() ==
                          'lesson plan') {
                        lessonPlanCategory =
                            assignedCoursesAllCategoriesModel[i]
                                .bundle
                                .courseCategoryIds[j];
                        // for (int k = 0;
                        //     k <
                        //         assignedCoursesAllCategoriesModel[i]
                        //             .bundle
                        //             .courses
                        //             .length;
                        //     k++) {
                        //   if (assignedCoursesAllCategoriesModel[i]
                        //           .bundle
                        //           .courses[k]
                        //           .courseCategoryId ==
                        //       assignedCoursesAllCategoriesModel[i]
                        //           .bundle
                        //           .courseCategoryIds[j]
                        //           .id) {
                        //     lessonPlanCategoryCoursesList.add(
                        //         assignedCoursesAllCategoriesModel[i]
                        //             .bundle
                        //             .courses[k]);
                        //   }
                        // }
                      }
                    }
                    for (int j = 0;
                        j <
                            assignedCoursesAllCategoriesModel[i]
                                .bundle
                                .courses
                                .length;
                        j++) {
                      if (!courses.contains(assignedCoursesAllCategoriesModel[i]
                          .bundle
                          .courses[j])) {
                        courses.add(assignedCoursesAllCategoriesModel[i]
                            .bundle
                            .courses[j]);
                      }
                    }
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              List<CourseModel> listCourses =
                                  getCategoryCourses(
                                      lessonPlanCategory!.id, courses);
                              nextScreen(
                                  context,
                                  LessonPlanOverview(
                                    courseList: listCourses,
                                    lessonPlanCategory: lessonPlanCategory!,
                                    currentBranchId: widget.currentBranchId,
                                  ));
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
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 8),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                      width: 21,
                                      height: 24,
                                      child: Image.asset(
                                        'assets/icons/LPO.png',
                                      )),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Flexible(
                                      child: Text(
                                    'Lesson Plan Overview',
                                    style: setTextStyle(12, FontWeight.w600),
                                  ))
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                List<CourseModel> listCourses =
                                    getCategoryCourses(
                                        lessonPlanCategory!.id, courses);
                                nextScreen(
                                    context,
                                    UpdateProgress(
                                      courseList: listCourses,
                                      lessonPlanCategory: lessonPlanCategory!,
                                      currentBranchId: widget.currentBranchId,
                                    ));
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
                                        width: 18,
                                        height: 24,
                                        child: Image.asset(
                                          'assets/icons/UP.png',
                                        )),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Flexible(
                                      child: Text(
                                        'Update Progress',
                                        style:
                                            setTextStyle(12, FontWeight.w600),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Course  ${categories.length > 1 ? 'Categories' : 'Category'}',
                        style: setTextStyle(20, FontWeight.w600),
                      ),
                      const SizedBox(height: 20),
                      GridView.builder(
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
                          return GestureDetector(
                            onTap: () {
                              List<CourseModel> listCourses =
                                  getCategoryCourses(
                                      categories[index].id, courses);
                              nextScreen(
                                context,
                                CategoryDetails(
                                  courses: listCourses,
                                  currentCategory: categories[index],
                                  categories: categories,
                                  currentBranchId: widget.currentBranchId,
                                ),
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: getColorFromHexString(
                                      categories[index].colorCode),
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
                                  if (categories[index]
                                          .logo
                                          .substring(
                                              categories[index].logo.length - 3)
                                          .toLowerCase() ==
                                      'png')
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        child: Image.network(
                                          Constants.capricsUploadsAPI +
                                              categories[index].logo,
                                        ),
                                      ),
                                    ),
                                  if (categories[index]
                                          .logo
                                          .substring(
                                              categories[index].logo.length - 3)
                                          .toLowerCase() ==
                                      'svg')
                                    ImageIcon(
                                      NetworkImage(Constants.capricsUploadsAPI +
                                          categories[index].logo),
                                      color: getIconColor(index),
                                    ),
                                  const SizedBox(width: 8),
                                  Flexible(
                                      child: Text(
                                    categories[index].name,
                                    style: setTextStyle(15, FontWeight.w500),
                                    // overflow: TextOverflow.ellipsis,
                                  ))
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  );
                }
              },
            ),
            const SizedBox(height: 20),
            CoursesHorizontalGrid(title: 'Recent Courses', onTap: () {}),
            const SizedBox(height: 20),
            StudentGradesCardGrid(
              title: 'Student Progress',
              currentBranchId: widget.currentBranchId,
              uniqueCategories: categories,
              courses: courses,
            ),
          ],
        ),
      ),
    );
  }

  List<CourseModel> getCategoryCourses(
      String categoryId, List<CourseModel> courses) {
    List<CourseModel> returnList = [];
    for (int i = 0; i < courses.length; i++) {
      if (courses[i].courseCategoryId == categoryId) {
        bool found = false;
        if (!found) returnList.add(courses[i]);
      }
    }
    return returnList;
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
