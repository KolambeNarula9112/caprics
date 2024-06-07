import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_category_widget.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/courseProgress/course_progress_model.dart';
import 'package:caprics/models/createCourseModels/created_course_model.dart';
import 'package:caprics/models/createCourseModels/new_course_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/course_details.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_course.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/topic/topics_view.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/get_categories.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/course_progress_details_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/created_course_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/circular_percent_indicator.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/custom_popup_menu_item.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class MyCourses extends StatefulWidget {
  const MyCourses({super.key});

  @override
  State<MyCourses> createState() => _MyCoursesState();
}

class _MyCoursesState extends State<MyCourses> {
  List moreItemList = ['View', 'Edit Course', 'Edit Content'];
  String searchInput = '';
  late Future coursesFuture;
  List<AssignedCoursesAllCategoriesModel> allCategories = [];
  List<CourseCategoryModel> categories = [];
  List uniqueCategories = [];
  bool categoriesFetched = false, coursesFetched = false;
  late List<GradeModel> grades;
  List<CreatedCourseModel> createdCourses = [];
  List<CourseProgressModel> courseProgressList = [];
  List<Map<String, List>> overallCourseProgress = [];

  @override
  void initState() {
    super.initState();
    // coursesFuture = getAllCreatedCourses();
    CreatedCourseProvider createdCourseProvider =
        Provider.of<CreatedCourseProvider>(context, listen: false);
    createdCourseProvider.getCreatedCourses();
    getCategories().then((value) {
      for (int i = 0; i < value.length; i++) {
        if (value[i].bundle != null) {
          for (int j = 0; j < value[i].bundle!.courseCategoryIds.length; j++) {
            if (!categories.contains(value[i].bundle!.courseCategoryIds[j]) &&
                !uniqueCategories
                    .contains(value[i].bundle!.courseCategoryIds[j].id)) {
              categories.add(value[i].bundle!.courseCategoryIds[j]);
              uniqueCategories.add(value[i].bundle!.courseCategoryIds[j].id);
            }
          }
        }
      }
      categoriesFetched = true;
      if (mounted) {
        setState(() {});
      }
    });
    getGrades().then((value) {
      grades = value;
      if (mounted) {
        setState(() {});
      }
    });
  }

  getCourseProgress() {
    CourseProgressDetailsProvider courseProgressDetailsModel;
    List<CourseModel> courses = [];
    for (var course in createdCourses) {
      Map<String, dynamic> json = course.toJson();
      // debugPrint('### json // $json');
      json['courseCategoryId'] = json['courseCategoryId']['_id'];
      courses.add(CourseModel.fromJson(json));
    }
    // debugPrint('@@@ in $courses');
    courseProgressDetailsModel =
        Provider.of<CourseProgressDetailsProvider>(context, listen: false);
    courseProgressDetailsModel.addCourses(courses);
    courseProgressDetailsModel.getProgressOfCourse();
    // debugPrint('@@@ out $courses');
  }

  getGradeName(gradeId) {
    for (var grade in grades) {
      if (grade.gradeId == gradeId) {
        return grade.gradeName;
      }
    }
    return 'Grade-Name';
  }

  @override
  Widget build(BuildContext context) {
    getCourseProgress();
    return Consumer2<CreatedCourseProvider, CourseProgressDetailsProvider>(
      builder:
          (context, createdCoursesProvider, courseProgressProvider, child) {
        List<CreatedCourseModel> filteredCreatedCourses = [];
        courseProgressList = courseProgressProvider.courseProgressListGetter;
        for (CourseProgressModel courseProgress in courseProgressList) {
          List progress = [0, 0];
          for (int i = 0;
              i < (courseProgress.courseProgress?.length ?? 0);
              i++) {
            progress[0] += courseProgress.courseProgress?[i].progress?[0];
            progress[1] += courseProgress.courseProgress?[i].progress?[1];
          }
          overallCourseProgress.add({courseProgress.courseId!: progress});
        }
        createdCourses = createdCoursesProvider.createdCourseGetter;
        filteredCreatedCourses = createdCourses.where((element) {
          return (element.name
                  ?.toLowerCase()
                  .contains(searchInput.toLowerCase()) ??
              false);
        }).toList();

        return SingleChildScrollView(
          child: categoriesFetched
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: TextFormField(
                          decoration: filterDropDownDecoration.copyWith(
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 20),
                            hintText: 'Search...',
                            hintStyle: setTextStyle(14, FontWeight.w400),
                            suffixIcon: const Padding(
                              padding: EdgeInsets.only(
                                  top: 12, bottom: 12, right: 20),
                              child: ImageIcon(
                                  AssetImage('assets/icons/search.png')),
                            ),
                          ),
                          onChanged: (val) {
                            searchInput = val;
                            setState(() {});
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text('Created Courses',
                            style: setTextStyle(20, FontWeight.w600)),
                      ),
                      createdCourses.isEmpty
                          ? Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: Text(
                                'No courses created yet!',
                                style: setTextStyle(20, FontWeight.w500),
                              ),
                            )
                          : (filteredCreatedCourses.isNotEmpty
                              ? GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 2,
                                          crossAxisSpacing: 3,
                                          mainAxisSpacing: 5,
                                          mainAxisExtent: 230),
                                  itemCount: filteredCreatedCourses.length,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    List progress = [0, 1];
                                    for (Map<String, List> element
                                        in overallCourseProgress) {
                                      if (element.keys.first ==
                                          filteredCreatedCourses[index].id) {
                                        progress = element[element.keys.first]!;
                                        break;
                                      }
                                    }
                                    var currentCourse =
                                        filteredCreatedCourses[index];
                                    return Card(
                                      surfaceTintColor: Colors.white,
                                      color: Colors.white,
                                      elevation: 4,
                                      child: Stack(
                                        children: [
                                          Column(
                                            children: [
                                              Flexible(
                                                child: Stack(
                                                  fit: StackFit.expand,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              5.0),
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                        child: Image.network(
                                                            ((currentCourse.fileName ??
                                                                            '')
                                                                        .contains(
                                                                            's3') &&
                                                                    currentCourse
                                                                            .fileName !=
                                                                        null)
                                                                ? currentCourse
                                                                    .fileName!
                                                                : Constants
                                                                        .capricsUploadsAPI +
                                                                    (currentCourse
                                                                            .fileName ??
                                                                        ''),
                                                            fit: BoxFit.cover),
                                                      ),
                                                    ),
                                                    Positioned(
                                                      top: 10,
                                                      left: 10,
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        40),
                                                            color:
                                                                appColorYellow),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal: 5,
                                                                  vertical: 2),
                                                          child: Text(
                                                            getGradeName(
                                                                currentCourse
                                                                    .gradeId
                                                                    ?.id),
                                                            style: setTextStyle(
                                                                10,
                                                                FontWeight
                                                                    .w500),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Positioned(
                                                        bottom: 10,
                                                        left: 10,
                                                        child: getCategoryWidget(
                                                            currentCourse
                                                                .courseCategoryId!
                                                                .id,
                                                            categories)),
                                                  ],
                                                ),
                                              ),
                                              Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 12,
                                                      vertical: 5),
                                                  child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Flexible(
                                                                child: Text(
                                                              currentCourse
                                                                      .name ??
                                                                  '',
                                                              style:
                                                                  setTextStyle(
                                                                      15,
                                                                      FontWeight
                                                                          .w600),
                                                            )),
                                                            const SizedBox(
                                                                width: 5),
                                                            Container(
                                                              decoration: BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              26),
                                                                  color: getColorFromHexString(
                                                                      currentCourse
                                                                          .subjectId
                                                                          ?.colorCode)),
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          8,
                                                                      vertical:
                                                                          2),
                                                              child: Text(
                                                                currentCourse
                                                                        .subjectId
                                                                        ?.name ??
                                                                    'Subject-Name',
                                                                style: setTextStyle(
                                                                    11,
                                                                    FontWeight
                                                                        .w500),
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                        const SizedBox(
                                                            height: 5),
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                SvgPicture
                                                                    .asset(
                                                                  'assets/icons/duration.svg',
                                                                  height: 18,
                                                                ),
                                                                const SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Text(
                                                                    '${currentCourse.durationValue} ${currentCourse.durationUnit}',
                                                                    style: setTextStyle(
                                                                        12,
                                                                        FontWeight
                                                                            .w400)),
                                                              ],
                                                            ),
                                                            getCircularPercentIndicatorWidget(
                                                                progress[0] /
                                                                    (progress[1] ==
                                                                            0
                                                                        ? 1
                                                                        : progress[
                                                                            1]),
                                                                '${(progress[0] / (progress[1] == 0 ? 1 : progress[1]) * 100).toInt()}%'),
                                                          ],
                                                        ),
                                                        const SizedBox(
                                                            height: 4)
                                                      ])),
                                            ],
                                          ),
                                          Positioned(
                                            right: -5,
                                            top: -5,
                                            child: PopupMenuButton(
                                              surfaceTintColor: Colors.white,
                                              enableFeedback: false,
                                              color: Colors.white,
                                              icon: const Icon(
                                                  Icons.more_vert_rounded,
                                                  color: Colors.black),
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                              position: PopupMenuPosition.under,
                                              itemBuilder: (context) {
                                                return moreItemList.map((e) {
                                                  int index =
                                                      moreItemList.indexOf(e);
                                                  onEditCourse() {
                                                    nextScreenReplacement(
                                                        context,
                                                        AddCourse(
                                                          categories:
                                                              categories,
                                                          isEdit: true,
                                                          createdCourse:
                                                              currentCourse,
                                                        ));
                                                  }

                                                  onEditContent() {
                                                    var currentCourseJson =
                                                        currentCourse.toJson();
                                                    currentCourseJson[
                                                            'classId'] =
                                                        currentCourseJson[
                                                            'classId']['_id'];
                                                    currentCourseJson[
                                                            'subjectId'] =
                                                        currentCourseJson[
                                                            'subjectId']['_id'];
                                                    currentCourseJson[
                                                            'courseCategoryId'] =
                                                        currentCourseJson[
                                                                'courseCategoryId']
                                                            ['_id'];
                                                    NewCourseModel newCourse =
                                                        NewCourseModel.fromJson(
                                                            currentCourseJson);
                                                    nextScreenReplacement(
                                                        context,
                                                        TopicsView(
                                                            newCourse:
                                                                newCourse));
                                                  }

                                                  onView() {
                                                    Map<String, dynamic>
                                                        courseModelJson =
                                                        currentCourse.toJson();
                                                    courseModelJson[
                                                            'courseCategoryId'] =
                                                        courseModelJson[
                                                                'courseCategoryId']
                                                            ['_id'];
                                                    debugPrint(
                                                        'my course data: $courseModelJson');
                                                    CourseModel course =
                                                        CourseModel.fromJson(
                                                            courseModelJson);
                                                    nextScreenReplacement(
                                                        context,
                                                        CourseDetails(
                                                            course,
                                                            getCategoryWidget(
                                                                currentCourse
                                                                    .courseCategoryId!
                                                                    .id,
                                                                categories),
                                                            currentCourse
                                                                .courseCategoryId!));
                                                  }

                                                  return CustomPopupMenuItem(
                                                    e,
                                                    onTap: e == 'View'
                                                        ? onView
                                                        : (e == 'Edit Course'
                                                            ? onEditCourse
                                                            : onEditContent),
                                                    index: index,
                                                    length: moreItemList.length,
                                                  );
                                                }).toList();
                                              },
                                            ),
                                          )
                                        ],
                                      ),
                                    );
                                  })
                              : Text(
                                  'No courses found!',
                                  style: setTextStyle(20, FontWeight.w500),
                                )),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.all(0),
                                shape: const CircleBorder(),
                              ),
                              onPressed: () {
                                nextScreen(
                                    context,
                                    AddCourse(
                                      categories: categories,
                                    ));
                                // nextScreen(context, const AddTabs(subtopicId: '65cc785f04862829a200c514', subtopicName: 'Sub-topic name'));
                              },
                              child: Container(
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            Color.fromRGBO(251, 227, 165, 1),
                                            Color.fromRGBO(255, 195, 39, 1)
                                          ])),
                                  child: const Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Icon(
                                      Icons.add,
                                      size: 40,
                                      color: Colors.white,
                                    ),
                                  ))),
                        ),
                      ),
                    ],
                  ))
              : Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: getCircularProgressIndicator(),
                  ),
                ),
        );
      },
    );
  }
}
