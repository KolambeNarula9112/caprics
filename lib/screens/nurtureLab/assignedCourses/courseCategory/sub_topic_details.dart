import 'package:caprics/colors/colors.dart';
import 'package:caprics/services/studentProgress/put_subtopic_in_course_progress.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/course_progress_details_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/assignedCourses/recent_courses_provider.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/subTopicContent/lesson_plan.dart';
import 'package:caprics/widgets/textWidgets/tab_bar_text.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:provider/provider.dart';

class SubTopicDetails extends StatefulWidget {
  final String topicName;
  final SubTopicModel subtopic;
  final CourseModel? course;
  final Function getStaffProgressByCourseCallback;
  final bool viewOnly;
  const SubTopicDetails(
      this.course, this.topicName,
      this.subtopic, this.getStaffProgressByCourseCallback ,
      {super.key, this.viewOnly = false});

  @override
  State<SubTopicDetails> createState() => _SubTopicDetailsState();
}

class _SubTopicDetailsState extends State<SubTopicDetails> with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = TabController(
      length: widget.subtopic.tabs.length,
      vsync: this,
    );
    putSubtopicInCourseProgress(widget.subtopic.id);
    Provider.of<CourseProgressDetailsProvider>(context, listen: false).getProgressOfCourse();
    Provider.of<RecentCoursesProvider>(context, listen: false).getCoursesIds();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
          ],
          body: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 2),
              Row(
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
                  // widget.viewOnly?
                  // Flexible(
                  //   child: Text(
                  //     widget.topicName,
                  //     style: setTextStyle(19.0, FontWeight.w600),
                  //     overflow: TextOverflow.ellipsis,
                  //   ),
                  // ):
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        if(widget.course != null && widget.topicName.isNotEmpty)
                          Row(
                            children: [
                              widget.course != null?
                              Text(
                                '${widget.course?.name} > ',
                                style: setTextStyle(12, FontWeight.w400),
                              ):
                              const SizedBox.shrink(),
                              widget.topicName.isNotEmpty?
                              Text(
                                widget.topicName,
                                style: setTextStyle(12, FontWeight.w400),
                              ):
                              const SizedBox.shrink(),
                            ],
                          ),

                        Text(
                          widget.subtopic.name,
                          style: setTextStyle(19.0, FontWeight.w600),
                        )
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: IntrinsicWidth(
                  child: Container(
                    decoration: BoxDecoration(
                        color: appColorYellow.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(100)),

                    child: TabBar(
                        tabAlignment: TabAlignment.start,
                        controller: tabController,
                        isScrollable: true,
                        splashFactory: NoSplash.splashFactory,
                        dividerColor: Colors.transparent,
                        indicatorColor: Colors.transparent,
                        indicatorWeight: 0.1,
                        padding: const EdgeInsets.all(5),
                        labelPadding: EdgeInsets.zero,
                        labelColor: Colors.black,
                        labelStyle: setTextStyle(12, FontWeight.w600),
                        unselectedLabelStyle: setTextStyle(12, FontWeight.w400),
                        indicatorSize: TabBarIndicatorSize.label,
                        indicatorPadding: EdgeInsets.zero,
                        indicator: BoxDecoration(
                            color: appColorYellow,
                            borderRadius: BorderRadius.circular(100)),
                        onTap: (index) {
                          setState(() {});
                        },
                        tabs: [
                          for (int i = 0; i < widget.subtopic.tabs.length; i++)
                            tabBarText(widget.subtopic.tabs[i].name, i,
                                tabController.index),
                        ]),
                  ),
                ),
              ),
              Flexible(
                child: widget.subtopic.tabs.isNotEmpty
                    ? LessonPlan(
                        course: widget.course,
                        subtopicId: widget.subtopic.id,
                        page: widget.subtopic.tabs[tabController.index].page,
                        viewOnly: widget.viewOnly,
                        getStaffProgressByCourseCallback: widget.getStaffProgressByCourseCallback
                    )
                    : const SizedBox.shrink(),
              )
            ],
          ),
        ),
      ),
    );
  }
}
