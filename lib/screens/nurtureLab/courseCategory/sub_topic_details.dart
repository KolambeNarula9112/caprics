import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/subTopicDetailsTabs/classroom_activity.dart';
import 'package:caprics/widgets/subTopicDetailsTabs/lesson_plan.dart';
import 'package:caprics/widgets/subTopicDetailsTabs/material_required.dart';
import 'package:caprics/widgets/textWidgets/tab_bar_text.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

import '../../../models/categoryModels/course.dart';
import '../../../models/gradeModels/grade.dart';
import '../../../services/nurtureLab/assignedCourses/get_grades.dart';

class SubTopicDetails extends StatefulWidget {
  final String topicName, subjectColor;
  final SubTopicModel subtopic;
  final CourseModel course;
  final String currentBranchId;
  const SubTopicDetails(this.course, this.topicName, this.subjectColor,
      this.subtopic, this.currentBranchId,
      {super.key});

  @override
  State<SubTopicDetails> createState() => _SubTopicDetailsState();
}

class _SubTopicDetailsState extends State<SubTopicDetails>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = TabController(
      length: widget.subtopic.tabs.length,
      vsync: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
              automaticallyImplyLeading: false,
              floating: true,
              scrolledUnderElevation: 0,
              backgroundColor: Colors.white,
              systemOverlayStyle: const SystemUiOverlayStyle(
                  statusBarColor: Colors.white,
                  statusBarIconBrightness: Brightness.dark),
              leading: Padding(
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
              titleSpacing: 0,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    '${widget.course.name} > ${widget.topicName}',
                    style: setTextStyle(10, FontWeight.w400),
                  ),
                  Text(
                    widget.subtopic.name,
                    style: setTextStyle(19.0, FontWeight.w600),
                    overflow: TextOverflow.ellipsis,
                  )
                ],
              ),
            )
          ],
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  alignment: Alignment.center,
                  // width: double.maxFinite,
                  height: 60,
                  decoration: BoxDecoration(
                      color: appColorYellow.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(100)),
                  child: TabBar(
                      // tabAlignment: TabAlignment.center,
                      controller: tabController,
                      isScrollable: true,
                      splashFactory: NoSplash.splashFactory,
                      dividerColor: Colors.transparent,
                      indicatorColor: Colors.transparent,
                      indicatorWeight: 0.1,
                      padding: const EdgeInsets.all(5),
                      labelPadding: const EdgeInsets.symmetric(
                          vertical: 0, horizontal: 5),
                      labelColor: Colors.black,
                      labelStyle: setTextStyle(12, FontWeight.w600),
                      unselectedLabelStyle: setTextStyle(12, FontWeight.w400),
                      indicator: BoxDecoration(
                          color: appColorYellow,
                          borderRadius: BorderRadius.circular(100)),
                      onTap: (index) {
                        setState(() {});
                      },
                      tabs: [
                        for (int i = 0; i < widget.subtopic.tabs.length; i++)
                          // SizedBox(
                          //   width: 120,
                          //   child: Tab(
                          //     text: widget.subtopic.tabs[i].name,
                          //     height: 55,
                          //   ),
                          // )
                          tabBarText(widget.subtopic.tabs[i].name, i,
                              tabController.index),
                      ]),
                ),
                Flexible(
                  child: widget.subtopic.tabs.isNotEmpty
                      ? LessonPlan(
                          widget.subjectColor,
                          widget.course,
                          widget.currentBranchId,
                          widget.subtopic.id,
                          widget.subtopic.tabs[tabController.index].page)
                      : const SizedBox.shrink(),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
