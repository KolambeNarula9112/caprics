import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/course_thumbnail_widget.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/courseProgress/course_progress_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/subjectModels/school_admin_subject_model.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/course_details.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/course_progress_details_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/assignedCourses/recent_courses_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/download_course_button.dart';
import 'package:caprics/widgets/circular_percent_indicator.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class RecentCoursesViewAll extends StatefulWidget {

  final List<GradeModel> grades;
  final List<CourseCategoryModel> categories;
  final List<CourseModel> courses;

  const RecentCoursesViewAll({super.key, required this.grades, required this.categories, required this.courses});

  @override
  State<RecentCoursesViewAll> createState() => _RecentCoursesViewAllState();
}

class _RecentCoursesViewAllState extends State<RecentCoursesViewAll> {

  List<CourseModel> courses = [];
  List<String> courseIds = [];
  List<SchoolAdminSubjectModel> schoolAdminSubjects = [];
  List<CourseProgressModel> courseProgressList = [];
  List<Map<String, List>> overallCourseProgress = [];
  late CourseProgressDetailsProvider courseProgressDetailsModel;
  late RecentCoursesProvider recentCoursesProvider;
  bool recentCoursesFetched =false;
  @override
  void initState() {
    super.initState();
    getRecentCourseIds();
    getSchoolAdminSubjectsByBranchId().then((value) => schoolAdminSubjects = value);
  }

  getRecentCourseIds() async {
    RecentCoursesProvider recentCoursesProvider = Provider.of<RecentCoursesProvider>(context, listen: false);
    CourseProgressDetailsProvider courseProgressDetailsModel = Provider.of<CourseProgressDetailsProvider>(context, listen: false);
    await recentCoursesProvider.getCoursesIds();
    await courseProgressDetailsModel.addCourses(widget.courses);
    await courseProgressDetailsModel.getProgressOfCourse();
    recentCoursesFetched = true;
    setState(() {});
  }

  getRecentCoursesDetails() {
    courses = [];
    for(String id in courseIds) {
      for(CourseModel course in widget.courses) {
        if(course.id == id) {
          courses.add(course);
          break;
        }
      }
    }
  }
  getCurrentCategory(String id) {
    for (int i = 0; i < widget.categories.length; i++) {
      if (widget.categories[i].id == id) {
        return widget.categories[i];
      }
    }
  }
  getGradeName(gradeId) {
    for(var grade in widget.grades) {
      if(grade.gradeId == gradeId) {
        return grade.gradeName;
      }
    }
    return 'Grade Name';
  }

  getSchoolAdminSubjectName(subjectId) {
    for(var subject in schoolAdminSubjects) {
      if(subject.id == subjectId){
        return subject.name;
      }
    }
    return 'Subject-Name';
  }

  getCategoryWidget(String id) {
    for (int i = 0; i < widget.categories.length; i++) {
      if (widget.categories[i].id == id) {
        return Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: getColorFromHexString(widget.categories[i].colorCode)),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(2),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Image.network(
                    widget.categories[i].logo.contains('s3')?
                    widget.categories[i].logo:
                    Constants.capricsUploadsAPI + widget.categories[i].logo,
                    fit: BoxFit.cover,
                    height: 15,
                  ),
                ),
              ),
              const SizedBox(width: 3),
              Text(
                widget.categories[i].name,
                style: setTextStyle(10, FontWeight.w500),
              ),
              const SizedBox(width: 5)
            ],
          ),
        );
      }
    }
    return const SizedBox.shrink();
  }

  getCourseCategoryObject(id) {
    Map<String, dynamic> category = {};
    for (int i = 0; i < widget.categories.length; i++) {
      if (widget.categories[i].id == id) {
        category['categoryName'] = widget.categories[i].name;
        category['iconPath'] =  widget.categories[i].logo;
        category['colorCode'] = widget.categories[i].colorCode;
        return category;
      }
    }
    return category;
  }

  getTopicAliases(id) {
    List<String> aliases = [];
    for (int i = 0; i < widget.categories.length; i++) {
      if (widget.categories[i].id == id) {
        aliases.add(widget.categories[i].topicAliasSingular);
        aliases.add(widget.categories[i].topicAliasPlural);
        break;
      }
    }
    return aliases;
  }

  @override
  Widget build(BuildContext context) {
    courseIds = context.watch<RecentCoursesProvider>().courseIdsGetter;
    getRecentCoursesDetails();
    courseProgressList = context.watch<CourseProgressDetailsProvider>().courseProgressListGetter;
    for(CourseProgressModel courseProgress in courseProgressList) {
      List progress = [0,0];
      for(int i=0; i<(courseProgress.courseProgress?.length ?? 0); i++) {
        progress[0] += courseProgress.courseProgress?[i].progress?[0];
        progress[1] += courseProgress.courseProgress?[i].progress?[1];
      }
      overallCourseProgress.add({courseProgress.courseId!: progress});
    }

    return Consumer2<CourseProgressDetailsProvider, RecentCoursesProvider>(
        builder: (context, courseProgress, recentCourses, child) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: courses.isNotEmpty?
            SafeArea(
              child: CustomScrollView(
                slivers: [
                  getBackButtonSliverAppBar(context, 'Recent Courses'),
                  SliverToBoxAdapter(
                    child: recentCoursesFetched?
                    GridView.builder(
                        shrinkWrap: true,
                        itemCount: courses.length,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 4,
                            mainAxisSpacing: 4,
                            childAspectRatio: 0.8
                        ),
                        itemBuilder: (context, index) {
                          List progress = [0,1];
                          for(Map<String, List> element in overallCourseProgress) {
                            if(element.keys.first == courses[index].id) {
                              progress = element[element.keys.first]!;
                            }
                          }
                          return GestureDetector(
                            onTap: () {
                              nextScreen(context, CourseDetails(courses[index], getCategoryWidget(courses[index].courseCategoryId), getCurrentCategory(courses[index].courseCategoryId)));
                            },
                            child: Card(
                              surfaceTintColor: Colors.white,
                              color: Colors.white,
                              elevation: 4,
                              child: Column(
                                children: [
                                  Flexible(
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(5.0),
                                          child: ClipRRect(
                                              borderRadius: BorderRadius.circular(10),
                                              child: courseThumbnailWidget(courses[index].fileName.split('.').last, courses[index].fileName, 16/9)

                                          ),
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
                                              child: Text(getGradeName(courses[index].gradeId.id), style: setTextStyle(10, FontWeight.w500),),
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                            bottom: 10,
                                            left: 10,
                                            child: getCategoryWidget(courses[index].courseCategoryId)
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                      child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Flexible(
                                                    child: Text(
                                                      courses[index].name,
                                                      style: setTextStyle(15, FontWeight.w600),
                                                    ),
                                                ),
                                                if(!Constants.prod)
                                                  DownloadCourseButton(
                                                      courseId: courses[index].id,
                                                      gradeName: getGradeName(courses[index].gradeId.id),
                                                      subjectName: getSchoolAdminSubjectName(courses[index].subjectId.id),
                                                      subjectColorCode: courses[index].subjectId.colorCode,
                                                      courseCategory: getCourseCategoryObject(courses[index].courseCategoryId),
                                                      topicDurationAliases: getTopicAliases(courses[index].courseCategoryId)
                                                  )
                                              ],
                                            ),
                                            const SizedBox(height: 5),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(26),
                                                      color: getColorFromHexString(courses[index].subjectId.colorCode)
                                                  ),
                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                  child: Text(getSchoolAdminSubjectName(courses[index].subjectId.id), style: setTextStyle(10, FontWeight.w500),),
                                                )
                                              ],
                                            ),
                                            const SizedBox(height: 5),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                courses[index].durationValue > 0?
                                                Row(
                                                  children: [
                                                    SvgPicture.asset('assets/icons/duration.svg', height: 18,),
                                                    const SizedBox(width: 5,),
                                                    Text('${courses[index].durationValue} ${courses[index].durationUnit}', style: setTextStyle(12, FontWeight.w400)),
                                                  ],
                                                ):
                                                const SizedBox(),
                                                getCircularPercentIndicatorWidget(progress[0]/(progress[1]==0?1:progress[1]), '${(progress[0]/(progress[1]==0?1:progress[1])*100).toInt()}%'),
                                              ],
                                            ),
                                          ]
                                      )
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                    ):
                    getCircularProgressIndicator(),
                  )
                ],
              ),
            ):
            const Text('data')
          );
        }
    );

  }
}
