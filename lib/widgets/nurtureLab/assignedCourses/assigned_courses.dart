import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/category_details.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseOverview/course_overview.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/updateProgress/update_progress.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/viewPlanner/view_planner.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/get_categories.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/nurtureLab/assignedCourses/recent_courses_horizontal_grid.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/nurtureLab/assignedCourses/student_grades_card_grid.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:caprics/models/courseModels/course.dart';

class AssignedCourses extends StatefulWidget {
  const AssignedCourses({
    super.key,
  });

  @override
  State<AssignedCourses> createState() => _AssignedCoursesState();
}

class _AssignedCoursesState extends State<AssignedCourses> {
  // late Future<List<AssignedCoursesAllCategoriesModel>> getCategoriesApiCall;
  CourseCategoryModel? lessonPlanCategory;
  List<CourseCategoryModel> categories = [];
  List<CourseModel> courses = [];
  late final List<GradeModel> grades;
  bool gradesFetched = false;

  @override
  void initState() {
    super.initState();
    getGrades().then((value) {
      grades = value;
      gradesFetched = true;
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: FutureBuilder<List<AssignedCoursesAllCategoriesModel>>(
          future: getCategories(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: CircularProgressIndicator(
                    color: appColorYellow,
                  ),
                ),
              );
            } else if (snapshot.hasData) {
              List<AssignedCoursesAllCategoriesModel>
                  assignedCoursesAllCategoriesModel = snapshot.data!;
              categories = [];
              List uniqueCategories = [];
              courses = [];
              for (int i = 0;
                  i < assignedCoursesAllCategoriesModel.length;
                  i++) {
                if (assignedCoursesAllCategoriesModel[i].bundle != null) {
                  for (int j = 0;
                      j <
                          assignedCoursesAllCategoriesModel[i]
                              .bundle!
                              .courseCategoryIds
                              .length;
                      j++) {
                    if (!categories.contains(
                            assignedCoursesAllCategoriesModel[i]
                                .bundle!
                                .courseCategoryIds[j]) &&
                        !uniqueCategories.contains(
                            assignedCoursesAllCategoriesModel[i]
                                .bundle!
                                .courseCategoryIds[j]
                                .id)) {
                      categories.add(assignedCoursesAllCategoriesModel[i]
                          .bundle!
                          .courseCategoryIds[j]);
                      uniqueCategories.add(assignedCoursesAllCategoriesModel[i]
                          .bundle!
                          .courseCategoryIds[j]
                          .id);
                    }
                    if (assignedCoursesAllCategoriesModel[i]
                            .bundle!
                            .courseCategoryIds[j]
                            .name
                            .toLowerCase() ==
                        'lesson plan') {
                      lessonPlanCategory = assignedCoursesAllCategoriesModel[i]
                          .bundle!
                          .courseCategoryIds[j];
                    }
                  }
                  for (int j = 0;
                      j <
                          assignedCoursesAllCategoriesModel[i]
                              .bundle!
                              .courses
                              .length;
                      j++) {
                    if (!courses.contains(assignedCoursesAllCategoriesModel[i]
                        .bundle!
                        .courses[j])) {
                      courses.add(assignedCoursesAllCategoriesModel[i]
                          .bundle!
                          .courses[j]);
                    }
                  }
                }
              }
              var tempCategories = [...categories];
              var tempCategoriesNames = [];
              for (var category in tempCategories) {
                tempCategoriesNames.add(category.name.toLowerCase());
              }
              // debugPrint('tempCategoriesNames $tempCategoriesNames ');
              categories = [];

              if (tempCategoriesNames.contains('lesson plan')) {
                categories.add(tempCategories.firstWhere(
                    (element) => element.name.toLowerCase() == 'lesson plan'));
              }
              if (tempCategoriesNames.contains('flip learning')) {
                categories.add(tempCategories.firstWhere((element) =>
                    element.name.toLowerCase() == 'flip learning'));
              }
              if (tempCategoriesNames.contains('in classroom activities')) {
                categories.add(tempCategories.firstWhere((element) =>
                    element.name.toLowerCase() == 'in classroom activities'));
              }
              if (tempCategoriesNames.contains('assignment')) {
                categories.add(tempCategories.firstWhere(
                    (element) => element.name.toLowerCase() == 'assignment'));
              }
              for (var category in tempCategories) {
                if (!categories.contains(category)) {
                  categories.add(category);
                }
              }

              return gradesFetched
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        if (lessonPlanCategory != null && courses.isNotEmpty)
                          if (getOverviewAndProgressCourses(
                                  lessonPlanCategory!.id, courses)
                              .isNotEmpty)
                            Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          List<CourseModel> listCourses =
                                              getOverviewAndProgressCourses(
                                                  lessonPlanCategory!.id,
                                                  courses);
                                          nextScreen(
                                              context,
                                              CourseOverview(
                                                courseList: listCourses,
                                                lessonPlanCategory:
                                                    lessonPlanCategory!,
                                                currentBranchId:
                                                    Constants.currentBranchId,
                                                grades: grades,
                                              ));
                                        },
                                        child: Container(
                                          alignment:
                                              AlignmentDirectional.center,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            color: appColorCream,
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.4),
                                                  blurRadius: 10,
                                                  spreadRadius: 2,
                                                  offset: const Offset(0, 2))
                                            ],
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              SizedBox(
                                                height: 28,
                                                child: Image.asset(
                                                  'assets/icons/LPO.png',
                                                  fit: BoxFit.fill,
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              Flexible(
                                                  child: Text(
                                                'Course Overview',
                                                maxLines: 2,
                                                style: setTextStyle(
                                                    12, FontWeight.w600),
                                                overflow: TextOverflow.ellipsis,
                                              ))
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          List<CourseModel> listCourses =
                                              getOverviewAndProgressCourses(
                                                  lessonPlanCategory!.id,
                                                  courses);
                                          nextScreen(
                                              context,
                                              UpdateProgress(
                                                courseList: listCourses,
                                                lessonPlanCategory:
                                                    lessonPlanCategory!,
                                                currentBranchId:
                                                    Constants.currentBranchId,
                                                grades: grades,
                                              ));
                                        },
                                        child: Container(
                                          alignment:
                                              AlignmentDirectional.center,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              color: appColorCream,
                                              boxShadow: [
                                                BoxShadow(
                                                    color: Colors.grey
                                                        .withOpacity(0.4),
                                                    blurRadius: 10,
                                                    spreadRadius: 2,
                                                    offset: const Offset(0, 2))
                                              ]),
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              SizedBox(
                                                  height: 28,
                                                  child: Image.asset(
                                                    'assets/icons/UP.png',
                                                    fit: BoxFit.fill,
                                                  )),
                                              const SizedBox(width: 6),
                                              Flexible(
                                                child: Text(
                                                  'Update Progress',
                                                  maxLines: 2,
                                                  style: setTextStyle(
                                                      12, FontWeight.w600),
                                                  overflow:
                                                      TextOverflow.ellipsis,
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
                              ],
                            ),
                        if (courses.isNotEmpty)
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  nextScreen(
                                      context,
                                      ViewPlanner(
                                          courses: courses,
                                          categories: categories));
                                },
                                child: Container(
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
                                    ],
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 18),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 30,
                                        child: Image.asset(
                                          'assets/icons/view_planner.png',
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Flexible(
                                          child: Text(
                                        'View Planner',
                                        maxLines: 2,
                                        style:
                                            setTextStyle(15, FontWeight.w600),
                                        overflow: TextOverflow.ellipsis,
                                      ))
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                            ],
                          ),
                        Text(
                          'Course ${categories.length > 1 ? 'Categories' : 'Category'}',
                          style: setTextStyle(20, FontWeight.w600),
                        ),
                        const SizedBox(height: 20),
                        categories.isNotEmpty
                            ? GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: 13,
                                        mainAxisSpacing: 20,
                                        childAspectRatio: 3.8),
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
                                          searchDelegateCourses: courses,
                                          currentCategory: categories[index],
                                          categories: categories,
                                          grades: grades,
                                        ),
                                      );
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: getColorFromHexString(
                                              categories[index].colorCode),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          boxShadow: [
                                            BoxShadow(
                                                color: Colors.grey
                                                    .withOpacity(0.4),
                                                blurRadius: 10,
                                                spreadRadius: 1,
                                                offset: const Offset(0, 2))
                                          ]),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 4),
                                      child: Row(
                                        children: [
                                          if (categories[index]
                                              .logo
                                              .contains('png'))
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 4),
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                                child: Image.network(
                                                  categories[index]
                                                          .logo
                                                          .contains('s3')
                                                      ? categories[index].logo
                                                      : Constants
                                                              .capricsUploadsAPI +
                                                          categories[index]
                                                              .logo,
                                                  fit: BoxFit.fill,
                                                ),
                                              ),
                                            ),
                                          if (categories[index]
                                              .logo
                                              .contains('svg'))
                                            ImageIcon(
                                              NetworkImage(categories[index]
                                                      .logo
                                                      .contains('s3')
                                                  ? categories[index].logo
                                                  : Constants
                                                          .capricsUploadsAPI +
                                                      categories[index].logo),
                                              color: getIconColor(index),
                                            ),
                                          const SizedBox(width: 8),
                                          Flexible(
                                              child: Text(
                                            categories[index].name,
                                            style: setTextStyle(
                                                13, FontWeight.w400),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ))
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              )
                            : Center(
                                child: Text(
                                    'No ${categories.length > 1 ? 'categories' : 'category'} available!')),
                        const SizedBox(height: 20),
                        // AspectRatio(
                        //   aspectRatio: 16/9,
                        //   child: VimeoPlayer(videoId: '710672758'),
                        // ),
                        // InkWell(
                        //   onTap: () async {
                        //     await FileDownloader.downloadFile(
                        //         url: 'https://player.vimeo.com/video/884814505/config',
                        //         name: 'Vimeo-123456789',
                        //         notificationType: NotificationType.disabled,
                        //         downloadDestination: DownloadDestinations.appFiles,
                        //         onProgress: (String? fileName, double progress) {
                        //           debugPrint('FILE HAS PROGRESS $progress');
                        //         },
                        //         onDownloadCompleted: (String path) {
                        //           debugPrint('FILE DOWNLOADED TO PATH: $path');
                        //         },
                        //         onDownloadError: (String error) {
                        //           debugPrint('DOWNLOAD ERROR: $error');
                        //         }
                        //     );
                        //   },
                        //   child: Padding(
                        //     padding: const EdgeInsets.all(8.0),
                        //     child: Text('download', style: setTextStyle(25, FontWeight.w900),),
                        //   ),
                        // ),

                        RecentCoursesHorizontalGrid(
                            title: 'Recent Courses',
                            categories: categories,
                            courses: courses,
                            grades: grades),
                        const SizedBox(height: 20),
                        StudentGradesCardGrid(
                          title: 'Student Progress',
                          currentBranchId: Constants.currentBranchId,
                          uniqueCategories: categories,
                          courses: courses,
                        ),
                      ],
                    )
                  : const SizedBox();
            }
            return const Center(
              child: Text('Failed to load categories!'),
            );
          },
        ),
      ),
    );
  }

  List<CourseModel> getOverviewAndProgressCourses(
      String categoryId, List<CourseModel> courses) {
    List<CourseModel> returnList = [];
    for (int i = 0; i < courses.length; i++) {
      if (courses[i].courseCategoryId == categoryId &&
          !(courses[i].isPrePrimary ?? false)) {
        returnList.add(courses[i]);
      }
    }
    return returnList;
  }

  List<CourseModel> getCategoryCourses(
      String categoryId, List<CourseModel> courses) {
    List<CourseModel> returnList = [];
    for (int i = 0; i < courses.length; i++) {
      if (courses[i].courseCategoryId == categoryId) {
        returnList.add(courses[i]);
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
