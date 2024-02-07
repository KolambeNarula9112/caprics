import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/models/categoryModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/courseProgress/course_progress_model.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/course_details.dart';
import 'package:caprics/stateManagementProviders/course_progress_details_provider.dart';
import 'package:caprics/stateManagementProviders/recent_courses_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/circular_percent_indicator.dart';
import 'package:caprics/widgets/pod_video_player.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class CoursesHorizontalGrid extends StatefulWidget {
  final dynamic title, onTap;
  final List<CourseCategoryModel> categories;
  final List<CourseModel> courses;

  const CoursesHorizontalGrid({
    required this.title,
    required this.onTap,
    required this.categories,
    required this.courses,
    super.key});

  @override
  State<CoursesHorizontalGrid> createState() => _CoursesHorizontalGridState();
}

class _CoursesHorizontalGridState extends State<CoursesHorizontalGrid> {
  List<CourseModel> courses = [];
  List<String> courseIds = [];
  List<CourseProgressModel> courseProgressList = [];
  List<Map<String, List>> overallCourseProgress = [];
  late CourseProgressDetailsProvider courseProgressDetailsModel;
  late RecentCoursesProvider recentCoursesProvider;
  bool recentCoursesFetched =false;
  @override
  void initState() {
    super.initState();
    getRecentCourseIds();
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


  getCourseContentPreviewWidget(dataType, fileName) {
    switch(dataType) {
      case 'png':
      case 'jpeg':
      case 'jpg':
      case 'gif':
        return Image.network(
          Constants.capricsUploadsAPI + fileName,
          fit: BoxFit.cover,
        );
      case 'mp4':
        PodPlayerController podPlayerController = initializePodPlayer('Network', fileName, false);
        PodPlayerController podPlayerController2 = PodPlayerController(
            playVideoFrom: PlayVideoFrom.network(
                Constants.capricsUploadsAPI + fileName
            ),
            podPlayerConfig: PodPlayerConfig(
                autoPlay: false,
                forcedVideoFocus: true,
                videoQualityPriority: [1080, 720, 360]
            )
        )..initialise();

        return PodVideoPlayerWidget(
            podPlayerController: podPlayerController
        );
    }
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
          return courses.isNotEmpty?
            Column(
            children: recentCoursesFetched?
            [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(widget.title, style: setTextStyle(20, FontWeight.w600),),
                  // GestureDetector(
                  //     onTap: widget.onTap,
                  //     child: Text('View all', style: setTextStyle(12, FontWeight.w400),)),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 240,
                child: GridView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: courses.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        crossAxisSpacing: 4,
                        mainAxisSpacing: 4,
                        childAspectRatio: 1.1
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
                          nextScreen(context, CourseDetails(courses[index], getCategoryWidget(courses[index].courseCategoryId), getCurrentCategory(courses[index].courseCategoryId), Constants.currentBranchId));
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
                                        child: getCourseContentPreviewWidget(courses[index].fileName.split('.').last, courses[index].fileName)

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
                                          child: Text(courses[index].gradeId.name, style: setTextStyle(10, FontWeight.w500),),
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
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 5),
                                  child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Flexible(child: Text(courses[index].name, maxLines: 2, overflow: TextOverflow.ellipsis, style: setTextStyle(15, FontWeight.w600),)),
                                            const SizedBox(width: 10,),
                                            Container(
                                              decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(26),
                                                  color: getColorFromHexString(courses[index].subjectId.colorCode)
                                              ),
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                              child: Text(courses[index].subjectId.name, style: setTextStyle(12, FontWeight.w500),),
                                            )
                                          ],
                                        ),
                                        const SizedBox(height: 10,),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                SvgPicture.asset('assets/icons/duration.svg', height: 18,),
                                                const SizedBox(width: 5,),
                                                Text('${courses[index].durationValue} ${courses[index].durationUnit}', style: setTextStyle(12, FontWeight.w400)),
                                              ],
                                            ),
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
                ),
              )
            ]:[],
          ):
            const SizedBox.shrink();
        },
    );
  }
}
