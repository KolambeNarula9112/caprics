import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/courseOverviewModels/course_overview.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/subjectModels/school_admin_subject_model.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/all_subtopic_%20slider_view.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseOverview/course_overview_related_courses.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/lessonPlanOverview/lesson_plan_overview.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/create_staff_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/delete_staff_progress.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/get_staff_progress.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/widgets/bottomSheets/nurtureLab/knowledge.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/mediaPlayers/pod_video_player.dart';
import 'package:caprics/widgets/not_found_alert_dialog.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:html_unescape/html_unescape.dart';
import 'package:pod_player/pod_player.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:vimeo_player_flutter/vimeo_player_flutter.dart';

class CourseDetails extends StatefulWidget {
  final CourseCategoryModel currentCategory;
  final Widget categoryWidget;
  final CourseModel course;
  const CourseDetails(this.course, this.categoryWidget, this.currentCategory,
      {super.key});

  @override
  State<CourseDetails> createState() => _CourseDetailsState();
}

class _CourseDetailsState extends State<CourseDetails> {
  List<ExpandableController> expandableControllerList = [];
  late final CourseDetailsModel courseDetails;
  bool courseFetched = false, skipClicked = false, completeClicked = false, isExpanded = false;
  List<GradeModel> grades = [];
  List<SchoolAdminSubjectModel> schoolAdminSubjects = [];
  List staffProgressResponse = [],
      gradeWiseCompletionStatus = [],
      gradeWiseSkippedStatus = [],
      gradesMarked = [];
  int totalSubtopics = 0, totalSkipped = 0, totalCompleted = 0;
  PodPlayerController? podPlayerController;
  String courseOutcome = '';
  String gradeName = '';

  @override
  initState() {
    super.initState();
    getGrades().then((value) {
      grades = value;
      for(var grade in value) {
        if(grade.gradeId == widget.course.gradeId.id) {
          gradeName = grade.gradeName;
          break;
        }
      }
      setState(() {});
    });
    getSchoolAdminSubjectsByBranchId().then((value) => schoolAdminSubjects = value);
    getCourseDetails(widget.course.id).then((course) {
      courseDetails = course;
      for(var topic in courseDetails.topics) {
        topic.subTopics.removeWhere((subtopic) => subtopic.visibility == false);
      }
      for (int i = 0; i < course.topics.length; i++) {
        // debugPrint('topic length: ${course.topics.length} // current $i');
        expandableControllerList.add(ExpandableController());
      }
      getGradesByCourse();
    });
    if(widget.course.fileName.contains('mp4')) {
      if(widget.course.fileName.contains('vimeo')) {
        podPlayerController = initializePodPlayer(PodPlayerVideoSource.vimeo, widget.course.fileName, false);
      } else if(widget.course.fileName.contains('youtube') || widget.course.fileName.contains('youtu.be')) {
        podPlayerController = initializePodPlayer(PodPlayerVideoSource.youtube, widget.course.fileName, false);
      } else {
        podPlayerController = initializePodPlayer(PodPlayerVideoSource.network, widget.course.fileName, false);
      }
    }
    courseOutcome = (widget.course.outcome.isNotEmpty && widget.course.outcome.length>150)? widget.course.outcome.substring(0, 150): widget.course.outcome;
    // debugPrint('### ${}');
  }

  getGradesByCourse() async{
    await getGrades().then((value) async {
      grades = [];
      for(GradeModel grade in value) {
        if(grade.gradeId == widget.course.gradeId.id) {
          for(Map<String, SectionAccessModel> section in Constants.sections) {
            if(section.keys.first == widget.course.bundleId && section.values.first.sectionId?.id == grade.id
                && (section.values.first.updateProgress ?? false)) {
              grades.add(grade);
              break;
            }
          }

        }
      }
    });
    debugPrint('grades $grades');
    await getStaffProgressByCourse();
  }

  getSchoolAdminSubjectName(subjectId) {
    for(var subject in schoolAdminSubjects) {
      if(subject.id == subjectId){
        return subject.name;
      }
    }
    return 'Subject-Name';
  }

  getStaffProgressByCourse() async{
    staffProgressResponse = await getStaffProgress();
    // debugPrint('staff $staffProgressResponse');
    await getCompletionStatus();
  }

  getCompletionStatus() {
    totalSubtopics = 0; totalSkipped=0; totalCompleted=0;
    gradesMarked = List.filled(grades.length, false);
    gradeWiseCompletionStatus = List.filled(grades.length, 0);
    gradeWiseSkippedStatus = List.filled(grades.length, 0);
    for(TopicModel topic in courseDetails.topics) {
      for(SubTopicModel subTopic in (topic.subTopics)) {
        totalSubtopics++;
        for(GradeModel grade in grades) {
          for(int i=0; i<staffProgressResponse.length; i++) {
            if (staffProgressResponse[i]['subtopicId'] == subTopic.id && staffProgressResponse[i]['sectionId'] == grade.id) {
              int gradeIndex = grades.indexOf(grade);
              if(staffProgressResponse[i]['completeStatus'] == 'completed') {
                gradeWiseCompletionStatus[gradeIndex]++;
                totalCompleted++;
              } else {
                gradeWiseSkippedStatus[gradeIndex]++;
                totalSkipped++;
              }
              break;
            }
          }
        }
      }
    }
    totalSubtopics *= (grades.isEmpty? 1: grades.length);
    if(mounted) {
      setState(() {
        courseFetched = true;
      });
    }
  }

  markSkipOrComplete(status) async{
    for(TopicModel topic in courseDetails.topics) {
      for(SubTopicModel subTopic in (topic.subTopics)) {
        for(GradeModel grade in grades) {
          int i = grades.indexOf(grade);
          if(gradesMarked[i] ) {
            await deleteStaffProgress(grade.id, null,
                null, subTopic.id);
            await createStaffProgress(grade.id, null,
                null, subTopic.id, status);
          } else if ((status == 'skip' && gradeWiseSkippedStatus[i] == (totalSubtopics/grades.length))
                    || (status == 'completed' && gradeWiseCompletionStatus[i] == (totalSubtopics/grades.length)))
          {
            await deleteStaffProgress(grade.id, null,
                null, subTopic.id);
          }
        }
      }
    }
  }

  getCourseContentPreviewWidget(dataType) {
    switch(dataType) {
      case 'png':
      case 'jpeg':
      case 'jpg':
      case 'gif':
        return Image.network(
          (widget.course.fileName.contains('s3'))?
          widget.course.fileName:
          Constants.capricsUploadsAPI + widget.course.fileName,
          fit: BoxFit.cover,
        );
      case 'mp4':
        return widget.course.fileName.contains('vimeo')?
        VimeoPlayer(videoId: widget.course.fileName.toString().split('/').toList().last):
        PodVideoPlayerWidget(
          podPlayerController: podPlayerController!
        );
    }
  }

  @override
  void dispose() {
    if(widget.course.fileName.contains('mp4')) {
      podPlayerController!.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: courseFetched?
      SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
          ],
          body: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(0),
                            child: IconButton(
                              onPressed: () {
                                if (Navigator.of(context).canPop()) {
                                  Navigator.pop(context);
                                } else {
                                  nextScreenReplacement(
                                      context,
                                      const LandingScreen(
                                        landingIndex: 0,
                                      ));
                                }
                              },
                              icon: SvgPicture.asset(
                                'assets/icons/backArrow.svg',
                                height: 18,
                              ),
                            ),
                          ),
                          Flexible(
                            child: Text(
                              widget.course.name,
                              style: setTextStyle(19.0, FontWeight.w600),
                              softWrap: true,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          )
                        ],
                      ),
                    ),
                    if(totalSubtopics > 0 && !(widget.course.isPrePrimary?? false))
                      Row(
                        children: [
                          IconButton(
                            visualDensity: const VisualDensity(horizontal: -4.0),
                            onPressed: () async{
                              if(grades.isNotEmpty) {
                                for(int i =0; i<gradesMarked.length; i++) {
                                  if(gradeWiseCompletionStatus[i]==(totalSubtopics/grades.length)) {
                                    gradesMarked[i] = true;
                                  } else {
                                    gradesMarked[i] = false;
                                  }
                                }
                                showModalBottomSheet(
                                  context: context,
                                  builder: (context) =>  StatefulBuilder(
                                      builder: (context, setState) =>
                                          SizedBox(
                                            width: double.maxFinite,
                                            child: Stack(
                                              clipBehavior: Clip.none,
                                              children: [
                                                Positioned(
                                                  top: -35,
                                                  right: 15,
                                                  child: InkWell(
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: const Icon(
                                                      Icons.close,
                                                      size: 35,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                                Column(
                                                  mainAxisSize: MainAxisSize.min,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    const SizedBox(height: 10,),
                                                    Row(
                                                      children: [
                                                        Padding(
                                                          padding:
                                                          const EdgeInsets.symmetric(horizontal: 10),
                                                          child: IconButton(
                                                            onPressed: () {
                                                              Navigator.pop(context);
                                                            },
                                                            icon: SvgPicture.asset(
                                                              'assets/icons/backArrow.svg',
                                                              height: 18,
                                                            ),
                                                          ),
                                                        ),
                                                        Text(
                                                          'Classes Complete',
                                                          style: setTextStyle(20, FontWeight.w600),
                                                        ),

                                                      ],
                                                    ),
                                                    const Divider(),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          for (int i = 0; i < grades.length; i++)
                                                            Row(
                                                              children: [
                                                                Checkbox(
                                                                  value: gradesMarked[i],
                                                                  activeColor: appColorYellow,
                                                                  shape: RoundedRectangleBorder(
                                                                    borderRadius: BorderRadius.circular(5),
                                                                  ),
                                                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                                                  visualDensity: const VisualDensity(horizontal: -4.0),
                                                                  onChanged: (val) {
                                                                    gradesMarked[i] = !gradesMarked[i];
                                                                    setState(() {});
                                                                  },
                                                                ),
                                                                const SizedBox(width: 10),
                                                                Text(
                                                                  grades[i].sectionName,
                                                                  style: setTextStyle(17, FontWeight.w400),
                                                                )
                                                              ],
                                                            ),
                                                          bottomSheetsButton(context, 'Save', () async{
                                                            setState(() {
                                                              completeClicked = true;
                                                              // debugPrint('1 completeClicked $completeClicked');
                                                            });
                                                            await markSkipOrComplete('completed');
                                                            await getStaffProgressByCourse();
                                                            setState(() {
                                                              completeClicked = false;
                                                              // debugPrint('2 completeClicked $completeClicked');
                                                            });
                                                            Navigator.pop(context);

                                                          }, tapped: completeClicked),
                                                          const SizedBox(height: 20,)
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                          )
                                  ),
                                );
                              }
                              else {
                                showNotFoundAlertDialog(context, 'You do not have access to update progress for this course!', 1);
                              }
                            },
                            icon: Icon(
                              Icons.check_circle,
                              size: 20,
                              color: ((totalCompleted==totalSubtopics) && !skipClicked && totalSubtopics!=0)? Colors.green: (totalCompleted==0)? appColorYellow: Colors.orange,
                            ),
                          ),
                          IconButton(
                            visualDensity: const VisualDensity(horizontal: -4.0),
                            onPressed: () async {
                              if(grades.isNotEmpty) {
                                for(int i =0; i<gradesMarked.length; i++) {
                                  if(gradeWiseSkippedStatus[i]==(totalSubtopics/grades.length)) {
                                    gradesMarked[i] = true;
                                  } else {
                                    gradesMarked[i] = false;
                                  }
                                }
                                showModalBottomSheet(
                                  context: context,
                                  builder: (context) =>  StatefulBuilder(
                                      builder: (context, setState) =>
                                          SizedBox(
                                            width: double.maxFinite,
                                            child: Stack(
                                              clipBehavior: Clip.none,
                                              children: [
                                                Positioned(
                                                  top: -35,
                                                  right: 15,
                                                  child: InkWell(
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: const Icon(
                                                      Icons.close,
                                                      size: 35,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                                Column(
                                                  mainAxisSize: MainAxisSize.min,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    const SizedBox(height: 10,),
                                                    Row(
                                                      children: [
                                                        Padding(
                                                          padding:
                                                          const EdgeInsets.symmetric(horizontal: 10),
                                                          child: IconButton(
                                                            onPressed: () {
                                                              Navigator.pop(context);
                                                            },
                                                            icon: SvgPicture.asset(
                                                              'assets/icons/backArrow.svg',
                                                              height: 18,
                                                            ),
                                                          ),
                                                        ),
                                                        Text(
                                                          'Classes Skip',
                                                          style: setTextStyle(20, FontWeight.w600),
                                                        ),
                                                      ],
                                                    ),
                                                    const Divider(),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          for (int i = 0; i < grades.length; i++)
                                                            Row(
                                                              children: [
                                                                Checkbox(
                                                                  value: gradesMarked[i],
                                                                  activeColor: appColorYellow,
                                                                  shape: RoundedRectangleBorder(
                                                                    borderRadius: BorderRadius.circular(5),
                                                                  ),
                                                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                                                  visualDensity: const VisualDensity(horizontal: -4.0),
                                                                  onChanged: (val) {
                                                                    gradesMarked[i] = !gradesMarked[i];
                                                                    setState(() {});
                                                                  },
                                                                ),
                                                                const SizedBox(width: 10),
                                                                Text(
                                                                  grades[i].sectionName,
                                                                  style: setTextStyle(17, FontWeight.w400),
                                                                )
                                                              ],
                                                            ),
                                                          bottomSheetsButton(context, 'Save', () async{
                                                            setState(() {
                                                              skipClicked = true;
                                                              // debugPrint('1 skipClicked $skipClicked');
                                                            });
                                                            await markSkipOrComplete('skip');
                                                            await getStaffProgressByCourse();
                                                            setState(() {
                                                              skipClicked = false;
                                                              // debugPrint('2 skipClicked $skipClicked');
                                                            });
                                                            Navigator.pop(context);
                                                          }, tapped: skipClicked),
                                                          const SizedBox(height: 20,)
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                          )
                                  ),
                                );
                              } else {
                                showNotFoundAlertDialog(context, 'You do not have access to update progress for this course!', 1);
                              }

                            },
                            icon: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: (totalSkipped==totalSubtopics && !completeClicked && totalSubtopics!=0)? Colors.red: (totalSkipped==0)? appColorYellow: Colors.orange,
                              ),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                            // Text(
                            //   (totalSkipped>0 && totalSubtopics!=0)? 'Skipped': 'Skip',
                            //   style: TextStyle(
                            //       color: (totalSkipped==totalSubtopics && !completeClicked && totalSubtopics!=0)? Colors.red: (totalSkipped==0)? appColorYellow: Colors.orange,
                            //       decoration: TextDecoration.underline,
                            //       decorationColor: (totalSkipped==totalSubtopics && !completeClicked && totalSubtopics!=0)? Colors.red: (totalSkipped==0)? appColorYellow: Colors.orange,
                            //       fontSize: 13,
                            //       fontWeight: FontWeight.w400,
                            //       fontFamily: 'Poppins'
                            //   ),
                            // ),
                          ),
                          const SizedBox(
                            width: 10,
                          )
                        ],
                      )
                  ],
                ),
                AspectRatio(
                  aspectRatio: 16/9,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: getCourseContentPreviewWidget(widget.course.fileName.split('.').last),
                      ),
                      if(gradeName.isNotEmpty)
                        Positioned(
                          top: 10,
                          left: 10,
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(40),
                                color: appColorYellow),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                              child: Text(
                                gradeName,
                                style: setTextStyle(10, FontWeight.w500),
                              ),
                            ),
                          ),
                        ),
                      Positioned(
                          bottom: 10, left: 10,
                          child: widget.categoryWidget
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      widget.course.outcome.isNotEmpty?
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Course Outcome',
                                style: setTextStyle(18, FontWeight.w600),
                              )
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(26),
                                      color: getColorFromHexString(widget.course.subjectId.colorCode)),
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  child: Text(
                                    getSchoolAdminSubjectName(widget.course.subjectId.id),
                                    style: setTextStyle(10, FontWeight.w500),
                                  ),
                                ),
                                if(widget.course.durationValue>0)
                                  Column(
                                    children: [
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.access_time_rounded,
                                            size: 18,
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            '${widget.course.durationValue} ${widget.course.durationUnit}',
                                            style: setTextStyle(14, FontWeight.w400),
                                          ),
                                        ],
                                      ),
                                    ],
                                  )

                              ],
                            ),
                          )
                        ],
                      ):
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(26),
                                color: getColorFromHexString(widget.course.subjectId.colorCode)),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            child: Text(
                              getSchoolAdminSubjectName(widget.course.subjectId.id),
                              style: setTextStyle(10, FontWeight.w500),
                            ),
                          ),
                          if(widget.course.durationValue>0)
                            Column(
                              children: [
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    const SizedBox(width: 5),
                                    const Icon(
                                      Icons.access_time_rounded,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      '${widget.course.durationValue} ${widget.course.durationUnit}',
                                      style: setTextStyle(14, FontWeight.w400),
                                    ),
                                  ],
                                ),
                              ],
                            )
                        ],
                      ),
                      if(widget.course.outcome.isNotEmpty)
                        Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                HtmlWidget(
                                  html_parser.parse(
                                      (isExpanded || widget.course.outcome.length <= 150)? widget.course.outcome: widget.course.outcome.substring(0, 150)
                                  ).outerHtml,
                                  textStyle: const TextStyle(
                                      fontFamily: 'Poppins'
                                  ),
                                ),
                                if(widget.course.outcome.length > 150)
                                  GestureDetector(
                                    onTap: () {
                                      isExpanded = !isExpanded;
                                      setState(() {});
                                    },
                                    child: Text(
                                      isExpanded ? 'Read Less' : 'Read More',
                                      style: TextStyle(
                                        color: appColorYellow,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                              ],
                            )
                        )
                    ],
                  ),
                ),
                const Divider(),
                if (courseFetched)
                  FutureBuilder(
                      future: lessonPlanOverview(context, courseDetails.id),
                      builder: (context, snapshot) {
                        if (snapshot.hasError || snapshot.data.toString() == 'error') {
                          return const Text('Failed to load related tags!');
                        }
                        else if (!snapshot.hasData) {
                          return Center(child: CircularProgressIndicator(color: appColorYellow,),);
                        }
                        else {
                          CourseOverviewModel? courseOverview;
                          if (snapshot.data.toString() != 'empty') {
                            courseOverview = snapshot.data;
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              if (courseOverview?.courseId?.id == courseDetails.id)
                                GestureDetector(
                                  onTap: (){
                                    (courseOverview?.courseLevelCategories ?? []).removeWhere((element) => element.categoryId == null);
                                    nextScreen(context, CourseOverviewRelatedCourses(courseOverview?.courseLevelCategories ?? [], widget.course, 0));
                                  },
                                  child: const Padding(
                                    padding: EdgeInsets.only(left: 30, right: 30, top: 10),
                                    child: ImageIcon(
                                      AssetImage('assets/icons/link.png'),
                                      size: 15,
                                    ),
                                  ),
                                ),
                              ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: courseDetails.topics.length,
                                  itemBuilder: (context, i) {
                                    int topicDuration = courseDetails.topics[i].duration == -1? courseDetails.topics[i].subTopics.length: courseDetails.topics[i].duration;
                                    return Padding(
                                      padding: const EdgeInsets.only(top: 20, bottom: 10, left: 20, right: 20),
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(10),
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.grey.withOpacity(0.5),
                                                  offset: const Offset(0, 1),
                                                  blurRadius: 4,
                                                  spreadRadius: 0.5)
                                            ]),
                                        child: ExpandablePanel(
                                            controller: expandableControllerList[i]..addListener(() {
                                              setState(() {});
                                            }),
                                            theme: const ExpandableThemeData(
                                                hasIcon: false,
                                                useInkWell: false,
                                                animationDuration: Duration(milliseconds: 200)
                                            ),
                                            header: Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                expandableControllerList[i].expanded
                                                    ? const BorderRadius.only(
                                                    topLeft: Radius.circular(10),
                                                    topRight: Radius.circular(10))
                                                    : BorderRadius.circular(10),
                                                color: appColorCream,
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 20),
                                                child: Row(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Flexible(
                                                      child: Row(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          expandableControllerList[i].expanded ?
                                                          const Icon(Icons.keyboard_arrow_up_rounded,) :
                                                          const Icon(Icons.keyboard_arrow_down_rounded,),
                                                          const SizedBox(width: 8),
                                                          Flexible(
                                                            child: Text(
                                                              courseDetails.topics[i].topicName ?? '',
                                                              style: setTextStyle(16, FontWeight.w600),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    if(topicDuration > 0)
                                                      Row(
                                                        mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                        children: [
                                                          Text(
                                                            '$topicDuration ${(topicDuration) > 1 ? widget.currentCategory.subTopicAliasPlural : widget.currentCategory.subTopicAliasSingular}',
                                                            style: setTextStyle(
                                                                14, FontWeight.w400),
                                                          ),
                                                        ],
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            collapsed: Container(),
                                            expanded: Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    for (int k = 0; k < ((courseOverview?.topicLevel?.length) ?? 0); k++)
                                                      if ((courseOverview?.topicLevel?[k].topicId?.id == courseDetails.topics[i].id) && courseOverview!.topicLevel![k].categories!.isNotEmpty)
                                                        GestureDetector(
                                                          onTap: (){
                                                            nextScreen(context, CourseOverviewRelatedCourses(courseOverview!.topicLevel![k].categories!, widget.course, 0));
                                                          },
                                                          child: const ImageIcon(
                                                            AssetImage('assets/icons/link.png'),
                                                            size: 15,
                                                          ),
                                                        ),
                                                    if ((courseDetails.topics[i].learningObjective ?? '').isNotEmpty)
                                                      Padding(
                                                          padding: const EdgeInsets.symmetric(vertical: 5),
                                                          child: HtmlWidget(
                                                            HtmlUnescape().convert(courseDetails.topics[i].learningObjective ?? ''),
                                                            textStyle: const TextStyle(
                                                                fontFamily: 'Poppins'
                                                            ),
                                                          )
                                                      ),
                                                    if ((courseDetails.topics[i].skills).isNotEmpty)
                                                      Row(
                                                        children: [
                                                          Text(
                                                            'Skills',
                                                            style: setTextStyle(14, FontWeight.w600),
                                                          ),
                                                          const SizedBox(width: 8),
                                                          Expanded(
                                                            child: SingleChildScrollView(
                                                              scrollDirection: Axis.horizontal,
                                                              child: Wrap(
                                                                spacing: 0,
                                                                children: (courseDetails.topics[i].skills).map((skill) {
                                                                  return skill.status != 'Active'?
                                                                  const SizedBox.shrink():
                                                                  Tooltip(
                                                                    message: skill.name,
                                                                    triggerMode: TooltipTriggerMode.tap,
                                                                    child: Container(
                                                                      height: 40,
                                                                      padding: const EdgeInsets.all(5),
                                                                      child: Image.network(
                                                                          (skill.fileName ?? '').contains('s3')?
                                                                          (skill.fileName ?? ''):
                                                                          Constants.capricsUploadsAPI + (skill.fileName ?? ''),
                                                                          fit: BoxFit.fill
                                                                      ),
                                                                    ),
                                                                  );
                                                                }).toList(),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),

                                                    if ((courseDetails.topics[i].methodologies).isNotEmpty)
                                                      Column(
                                                        children: [
                                                          const SizedBox(height: 10),
                                                          Row(
                                                            children: [
                                                              Text(
                                                                  'Methodology',
                                                                  style: setTextStyle(14, FontWeight.w600)
                                                              ),
                                                              const SizedBox(width: 8),
                                                              Expanded(
                                                                child: SingleChildScrollView(
                                                                  scrollDirection:
                                                                  Axis.horizontal,
                                                                  child: Wrap(
                                                                    children: (courseDetails.topics[i].methodologies).map((method) {
                                                                      return method.status != 'Active'?
                                                                      const SizedBox.shrink():
                                                                      Tooltip(
                                                                        message: method.name,
                                                                        triggerMode: TooltipTriggerMode.tap,
                                                                        child: Container(
                                                                          height: 40,
                                                                          padding: const EdgeInsets.all(5),
                                                                          child: Image.network(
                                                                            method.fileName.contains('s3')?
                                                                            method.fileName:
                                                                            Constants.capricsUploadsAPI + method.fileName,
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }).toList(),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    const SizedBox(height: 12),
                                                    Column(
                                                        children: (courseDetails.topics[i].subTopics).map((e) {
                                                          int j = (courseDetails.topics[i].subTopics).indexOf(e);
                                                          return Column(
                                                            children: [
                                                              GestureDetector(
                                                                onTap: () {
                                                                  if(podPlayerController != null) {
                                                                    podPlayerController!.pause();
                                                                  }
                                                                  nextScreen(
                                                                      context,
                                                                      AllSubtopicSliderView(
                                                                        course: widget.course,
                                                                        topic: courseDetails.topics[i],
                                                                        getStaffProgressByCourseCallback: getStaffProgressByCourse,
                                                                        selectedIndex: j,
                                                                      )
                                                                    // SubTopicDetails(
                                                                    //     widget.course,
                                                                    //     courseDetails.topics[i].topicName ?? '',
                                                                    //     courseDetails.topics[i].subTopics[j],
                                                                    //     getStaffProgressByCourse
                                                                    // )
                                                                  );
                                                                },
                                                                child: Container(
                                                                  decoration: BoxDecoration(
                                                                      color: Colors.white,
                                                                      borderRadius: BorderRadius.circular(10),
                                                                      border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1)),
                                                                      boxShadow: [
                                                                        BoxShadow(
                                                                            color: Colors.grey.withOpacity(0.4),
                                                                            offset: const Offset(0, 0),
                                                                            blurRadius: 4,
                                                                            spreadRadius: 0.1)
                                                                      ]
                                                                  ),
                                                                  padding: const EdgeInsets.all(10),
                                                                  child: Column(
                                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                                    children: [
                                                                      Row(
                                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                        children: [
                                                                          Flexible(
                                                                            child: Text(
                                                                              courseDetails.topics[i].subTopics[j].name,
                                                                              style: setTextStyle(16, FontWeight.w500),
                                                                            ),
                                                                          ),
                                                                          Row(
                                                                            children: [
                                                                              for (int l = 0; l < ((courseOverview?.subtopicLevel?.length) ?? 0); l++)
                                                                                if (courseOverview?.subtopicLevel?[l].subTopicId?.id == courseDetails.topics[i].subTopics[j].id)
                                                                                  InkWell(
                                                                                    onTap: () {
                                                                                      nextScreen(context, CourseOverviewRelatedCourses(courseOverview!.subtopicLevel![l].categories!, widget.course, 0));
                                                                                    },
                                                                                    child: const ImageIcon(
                                                                                      AssetImage('assets/icons/link.png'),
                                                                                      size: 15,
                                                                                    ),
                                                                                  ),
                                                                              const SizedBox(width: 5),
                                                                              const Icon(Icons.keyboard_arrow_right)
                                                                            ],
                                                                          )
                                                                        ],
                                                                      ),
                                                                      (courseDetails.topics[i].subTopics[j].description).isNotEmpty?
                                                                      Text(
                                                                        courseDetails.topics[i].subTopics[j].description,
                                                                        style: setTextStyle(13, FontWeight.w400),
                                                                        softWrap: true,
                                                                        maxLines: 4,
                                                                        overflow: TextOverflow.ellipsis,
                                                                      ):
                                                                      const SizedBox.shrink()
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                              const SizedBox(height: 10),
                                                            ],
                                                          );
                                                        }).toList()
                                                    )

                                                  ],
                                                )
                                              // FutureBuilder(
                                              //     future: lessonPlanOverview(context, courseDetails.id),
                                              //     builder: (context, snapshot) {
                                              //       if (snapshot.hasError || snapshot.data.toString() == 'error') {
                                              //         return const Text('Failed to load related tags!');
                                              //       }
                                              //       else if (!snapshot.hasData) {
                                              //         return Center(child: CircularProgressIndicator(color: appColorYellow,),);
                                              //       }
                                              //       else {
                                              //
                                              //
                                              //
                                              //
                                              //         return ;
                                              //       }
                                              //     }
                                              // ),
                                            )),
                                      ),
                                    );
                                  }),
                            ],
                          );
                        }
                      }
                  ),
                if (courseFetched && widget.course.knowledgeGained.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                    child: GestureDetector(
                      onTap: () {
                        showKnowledgeBottomSheet(context, widget.course.knowledgeGained);
                      },
                      child: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: appColorYellow.withOpacity(0.2)
                          ),
                          padding: const EdgeInsets.all(10),
                          child: ImageIcon(
                            const AssetImage('assets/icons/knowledge.png'),
                            color: appColorYellow,
                            size: 40,
                          )),
                    ),
                  ),
                const SizedBox(height: 10)
              ],
            ),
          ),
        ),
      ):
      Center(child: CircularProgressIndicator(color: appColorYellow,),),
    );
  }
}
