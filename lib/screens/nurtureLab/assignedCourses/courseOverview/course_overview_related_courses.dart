import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/courseProgress/course_progress_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/course_details.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/get_categories.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/course_progress_details_provider.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/nurtureLab/assign_to_class.dart';
import 'package:caprics/widgets/circular_percent_indicator.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/textWidgets/tab_bar_text.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/courseOverviewModels/topic_level_model.dart';
import 'package:caprics/utility/constants.dart';
import 'package:provider/provider.dart';

class CourseOverviewRelatedCourses extends StatefulWidget {
  final List<Categories> categories;
  final CourseModel course;
  final int initialIndex;
  const CourseOverviewRelatedCourses(
      this.categories, this.course, this.initialIndex,
      {super.key});

  @override
  State<CourseOverviewRelatedCourses> createState() =>
      _CourseOverviewRelatedCoursesState();
}

class _CourseOverviewRelatedCoursesState
    extends State<CourseOverviewRelatedCourses> with TickerProviderStateMixin {
  late TabController tabController;
  TextStyle selectedStyle = setTextStyle(14, FontWeight.w600, appColorYellow),
      unselectedStyle = setTextStyle(14, FontWeight.w600);
  List<GradeModel> grades = [];
  List<CourseModel> allCourses = [];
  List<CourseProgressModel> courseProgressList = [];
  List<Map<String, List>> overallCourseProgress = [];
  late CourseProgressDetailsProvider courseProgressDetailsModel;

  @override
  void initState() {
    super.initState();
    getGrades().then((value) {
      grades = value;
      // setState(() {});
    });
    getCategories().then((value) {
      for (AssignedCoursesAllCategoriesModel elem in value) {
        if (elem.bundle != null) {
          for (CourseModel course in elem.bundle!.courses) {
            if (!allCourses.contains(course)) {
              allCourses.add(course);
            }
          }
        }
      }
      if (mounted) {
        setState(() {});
      }
      courseProgressDetailsModel =
          Provider.of<CourseProgressDetailsProvider>(context, listen: false);
      courseProgressDetailsModel.addCourses(allCourses);
      courseProgressDetailsModel.getProgressOfCourse();
    });
    tabController = TabController(
        length: widget.categories.length,
        vsync: this,
        initialIndex: widget.initialIndex);
  }

  getCategoryWidget() {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: getColorFromHexString(
              widget.categories[tabController.index].categoryId!.colorCode)),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(2),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.network(
                Constants.capricsUploadsAPI +
                    widget.categories[tabController.index].categoryId!.logo,
                fit: BoxFit.cover,
                height: 15,
              ),
            ),
          ),
          const SizedBox(width: 3),
          Text(
            widget.categories[tabController.index].categoryId!.name,
            style: setTextStyle(10, FontWeight.w500),
          ),
          const SizedBox(width: 5)
        ],
      ),
    );
  }

  getGradeName(courseId) {
    for (var course in allCourses) {
      if (course.id == courseId) {
        for (var grade in grades) {
          if (grade.gradeId == course.gradeId.id) {
            return grade.gradeName;
          }
        }
        break;
      }
    }
    return 'Grade-Name';
  }

  getSectionId(courseId) {
    for (var course in allCourses) {
      if (course.id == courseId) {
        for (var grade in grades) {
          if (grade.gradeId == course.gradeId.id) {
            return grade.id;
          }
        }
        break;
      }
    }
    return 'Section-id';
  }

  getTappedCourseModel(courseId) {
    for (var course in allCourses) {
      if (course.id == courseId) {
        return course;
      }
    }
    return '404';
  }

  @override
  Widget build(BuildContext context) {
    courseProgressList =
        context.watch<CourseProgressDetailsProvider>().courseProgressListGetter;
    for (CourseProgressModel courseProgress in courseProgressList) {
      List progress = [0, 0];
      for (int i = 0; i < (courseProgress.courseProgress?.length ?? 0); i++) {
        progress[0] += courseProgress.courseProgress?[i].progress?[0];
        progress[1] += courseProgress.courseProgress?[i].progress?[1];
      }
      overallCourseProgress.add({courseProgress.courseId!: progress});
      setState(() {});
    }
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) =>
              [getBackButtonSliverAppBar(context, widget.course.name)],
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: TextFormField(
                  //         decoration: textInputDecoration.copyWith(
                  //           contentPadding:
                  //               const EdgeInsets.symmetric(horizontal: 20),
                  //           hintText: 'Search...',
                  //           hintStyle: setTextStyle(14, FontWeight.w400),
                  //           suffixIcon: const Padding(
                  //             padding: EdgeInsets.only(
                  //                 top: 12, bottom: 12, right: 20),
                  //             child: ImageIcon(
                  //                 AssetImage('assets/icons/search.png')),
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //     const SizedBox(
                  //       width: 10,
                  //     ),
                  //     GestureDetector(
                  //       onTap: () {
                  //         showFiltersBottomSheet(context);
                  //       },
                  //       child: Container(
                  //         decoration: BoxDecoration(
                  //             border: Border.all(
                  //                 color: const Color.fromRGBO(26, 35, 47, 0.1),
                  //                 width: 1),
                  //             borderRadius: BorderRadius.circular(20)),
                  //         height: 50,
                  //         width: 35,
                  //         // padding: EdgeInsets.all(8),
                  //         child: Padding(
                  //           padding: const EdgeInsets.symmetric(horizontal: 5),
                  //           child: Image.asset(
                  //             'assets/icons/filter.png',
                  //             scale: 1.6,
                  //           ),
                  //         ),
                  //       ),
                  //     )
                  //   ],
                  // ),
                  // const SizedBox(height: 10),
                  IntrinsicWidth(
                    child: Container(
                      decoration: BoxDecoration(
                          color: appColorYellow.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(100)),
                      child: TabBar(
                          tabAlignment: TabAlignment.center,
                          controller: tabController,
                          isScrollable: true,
                          splashFactory: NoSplash.splashFactory,
                          dividerColor: Colors.transparent,
                          indicatorColor: Colors.transparent,
                          indicatorWeight: 0.1,
                          padding: const EdgeInsets.all(5),
                          labelPadding: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: 0),
                          labelColor: Colors.black,
                          labelStyle: setTextStyle(12, FontWeight.w600),
                          unselectedLabelStyle:
                              setTextStyle(12, FontWeight.w400),
                          indicator: BoxDecoration(
                              color: appColorYellow,
                              borderRadius: BorderRadius.circular(100)),
                          onTap: (index) {
                            setState(() {});
                          },
                          tabs: [
                            for (int i = 0; i < widget.categories.length; i++)
                              if (widget.categories[i].categoryId?.name != null)
                                tabBarText(
                                    widget.categories[i].categoryId?.name,
                                    0,
                                    tabController.index)
                              else
                                const SizedBox.shrink(),
                          ]),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount:
                        widget.categories[tabController.index].courses!.length,
                    itemExtent: 140,
                    itemBuilder: (context, index) {
                      List progress = [0, 1];
                      for (Map<String, List> element in overallCourseProgress) {
                        if (element.keys.first ==
                            widget.categories[tabController.index]
                                .courses![index].id) {
                          progress = element[element.keys.first]!;
                        }
                      }
                      return GestureDetector(
                        onTap: () {
                          var course = getTappedCourseModel(widget
                              .categories[tabController.index]
                              .courses?[index]
                              .id);
                          if (course == '404') {
                            showSnackbar(context, 'Course Not Available!');
                          } else {
                            nextScreen(
                              context,
                              CourseDetails(
                                  course,
                                  getCategoryWidget(),
                                  widget.categories[tabController.index]
                                      .categoryId!),
                            );
                          }
                        },
                        child: Card(
                          surfaceTintColor: Colors.white,
                          color: Colors.white,
                          elevation: 10,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: widget
                                                    .categories[
                                                        tabController.index]
                                                    .courses![index]
                                                    .fileName !=
                                                null
                                            ? Image.network(
                                                Constants.capricsUploadsAPI +
                                                    widget
                                                        .categories[
                                                            tabController.index]
                                                        .courses![index]
                                                        .fileName!,
                                                fit: BoxFit.fill,
                                              )
                                            : Image.asset(
                                                'assets/images/stMarySchool.png',
                                                fit: BoxFit.fill,
                                              ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 10,
                                      left: 10,
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(40),
                                            color: appColorYellow),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 5, vertical: 2),
                                          child: Text(
                                            // 'Grade 1',
                                            getGradeName(widget
                                                .categories[tabController.index]
                                                .courses![index]
                                                .id),
                                            style: setTextStyle(
                                                10, FontWeight.w500),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 10,
                                      left: 10,
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(40),
                                            color: getColorFromHexString(widget
                                                .categories[tabController.index]
                                                .categoryId!
                                                .colorCode)),
                                        child: Row(
                                          children: [
                                            getCategoryWidget(),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Flexible(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 8),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            // mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Flexible(
                                                  child: Text(
                                                widget
                                                    .categories[
                                                        tabController.index]
                                                    .courses![index]
                                                    .name!,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: setTextStyle(
                                                    15, FontWeight.w600),
                                              )),
                                              const SizedBox(width: 5),
                                              getCircularPercentIndicatorWidget(
                                                  progress[0] /
                                                      (progress[1] == 0
                                                          ? 1
                                                          : progress[1]),
                                                  '${(progress[0] / (progress[1] == 0 ? 1 : progress[1]) * 100).toInt()}%'),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Container(
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(26),
                                                color: getColorFromHexString(widget
                                                    .course
                                                    .subjectId
                                                    .colorCode)), // const Color.fromRGBO(141, 205, 251, 1)),
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 2),
                                            child: Text(
                                              widget.course.subjectId.name,
                                              style: setTextStyle(
                                                  12, FontWeight.w500),
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                'assets/icons/duration.svg',
                                                height: 15,
                                              ),
                                              const SizedBox(width: 6),
                                              Text(
                                                  '${widget.categories[tabController.index].courses![index].durationValue} ${widget.categories[tabController.index].courses![index].durationUnit}',
                                                  style: setTextStyle(
                                                      11, FontWeight.w400)),
                                            ],
                                          )
                                        ],
                                      ),
                                      if (widget.categories[tabController.index]
                                          .categoryId!.isAssignedToStudents)
                                        InkWell(
                                          onTap: () {
                                            showAssignToClassBottomSheet(
                                              context,
                                              widget.course.gradeId.id,
                                              widget
                                                  .categories[
                                                      tabController.index]
                                                  .courses![index]
                                                  .id,
                                              widget
                                                  .categories[
                                                      tabController.index]
                                                  .courses![index]
                                                  .name,
                                              widget.course.bundleId,
                                            );
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                color: Colors.black),
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 2),
                                            child: Text(
                                              'Assign',
                                              style: setTextStyle(
                                                  15,
                                                  FontWeight.w500,
                                                  Colors.white),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  )
                  // categoryWidgets.elementAt(tabController.index)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
