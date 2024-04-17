import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/viewPlannerModels/activity_manager_by_course_id.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/viewPlanner/get_daily_activites_by_course_id.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/subTopicContent/lesson_plan.dart';
import 'package:caprics/widgets/textWidgets/tab_bar_text.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class DailyActivities extends StatefulWidget {
  final String courseId;
  DailyActivities({required this.courseId, super.key});

  @override
  State<DailyActivities> createState() => _DailyActivitiesState();
}

class _DailyActivitiesState extends State<DailyActivities> with TickerProviderStateMixin{
  late TabController tabController;
  int selectedIndex = 0, tabIndex = 0;
  bool  isScrolling = false;
  late Future activityManagerFuture;
  List<TabController> tabControllers = [];

  @override
  void initState() {
    super.initState();
    tabController = TabController(
      length: 0,
      vsync: this,
    );
    activityManagerFuture = getDailyActivitiesByCourseId(widget.courseId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar (
        context, 'Daily Activities',
        back: true,
      ),
      body: FutureBuilder(
        future: activityManagerFuture,
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: getCircularProgressIndicator(),
            );
          } else if(snapshot.hasError || !snapshot.hasData || snapshot.data == false) {
            return Center(
              child: Text(
                'Failed to get activities',
                style: setTextStyle(15, FontWeight.w500),
              ),
            );
          } else {
            List<ActivityManager> activityManager = snapshot.data;
            tabController = TabController(
                length: activityManager[selectedIndex].tabs?.length ?? 0,
                initialIndex: tabIndex,
                vsync: this
            );
            return Column(
              children: [
                CarouselSlider.builder(
                    itemCount: activityManager.length,
                    itemBuilder: (context, index, currentIndex) {
                      ActivityManager currentActivity = activityManager[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.30),
                                spreadRadius: 5,
                                blurRadius: 7,
                              ),
                            ],
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 10, left: 10, right: 10),
                                  child: Text(
                                      currentActivity.name ?? '',
                                    style: setTextStyle(16, FontWeight.w500),
                                  ),
                                ),
                                if ((currentActivity.skills ?? []).isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: Column(
                                      children: [
                                        const SizedBox(height: 10,),
                                        Row(
                                          children: [
                                            Text('Skills',
                                                style: setTextStyle(16, FontWeight.w600)),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                child: Wrap(
                                                    spacing: 8,
                                                    children: (currentActivity.skills ?? []).map((skill) {
                                                      return Tooltip(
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
                                                    }).toList()),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                if ((currentActivity.intelligence ?? []).isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                                'Multiple intelligence',
                                                style: setTextStyle(16, FontWeight.w600)
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                child: Wrap(
                                                    spacing: 8,
                                                    children: (currentActivity.intelligence ?? []).map((skill) {
                                                      return Tooltip(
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
                                                    }).toList()),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                if((currentActivity.tabs ?? []).isNotEmpty && !isScrolling)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: appColorYellow.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(100)
                                      ),
                                      child: TabBar(
                                        // tabAlignment: TabAlignment.center,
                                          controller: tabController,
                                          isScrollable: true,
                                          splashFactory: NoSplash.splashFactory,
                                          dividerColor: Colors.transparent,
                                          indicatorColor: Colors.transparent,
                                          indicatorWeight: 0.1,
                                          padding: const EdgeInsets.all(5),
                                          labelPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
                                          labelColor: Colors.black,
                                          labelStyle: setTextStyle(12, FontWeight.w600),
                                          unselectedLabelStyle: setTextStyle(12, FontWeight.w400),
                                          indicator: BoxDecoration(
                                              color: appColorYellow,
                                              borderRadius: BorderRadius.circular(100)),
                                          onTap: (index) {
                                            debugPrint('index of tab $index');
                                            tabController.index = index;
                                            tabIndex = index;
                                            tabController.animateTo(index);
                                            setState(() {});
                                          },
                                          tabs: [
                                            for (int i = 0; i < (currentActivity.tabs?.length ?? 0); i++)
                                              tabBarText(
                                                  currentActivity.tabs?[i].name, i,
                                                  tabController.index
                                              ),
                                          ]),
                                    ),
                                  ),
                                if((currentActivity.tabs ?? []).isNotEmpty)
                                  LessonPlan(
                                    subtopicId: '',
                                    page: currentActivity.tabs?[tabController.index].page ?? [],
                                    viewOnly: true,
                                    getStaffProgressByCourseCallback: () {},
                                  )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    options: CarouselOptions(
                        initialPage: selectedIndex,
                        height: MediaQuery.of(context).size.height*0.85,
                        viewportFraction: 1.0,
                        enableInfiniteScroll: false,
                        onPageChanged: (index , reason) {
                          selectedIndex = index;
                          tabIndex = 0;
                          setState(() {});
                        },
                        onScrolled: (value) {
                          isScrolling = true;
                          setState(() {});
                          if(value != null) {
                            if((value % 1) == 0) {
                              isScrolling = false;
                              setState(() {});
                            }
                          }
                        }
                    )
                ),
                DotsIndicator(
                  decorator: DotsDecorator(
                      activeColor: appColorYellow,
                      color: const Color.fromRGBO(227, 227, 227, 1),
                      // size: const Size(12, 5),
                      // activeSize: const Size(32,5),
                      // activeShape: RoundedRectangleBorder(
                      //     borderRadius: BorderRadius.circular(4)
                      // ),
                      // shape: RoundedRectangleBorder(
                      //   borderRadius: BorderRadius.circular(4),
                      // ),
                      spacing: const EdgeInsets.symmetric(horizontal: 3)
                  ),
                  dotsCount: activityManager.length,
                  position: selectedIndex,
                ),
              ],
            );
          }
        },
      )
    );
  }
}
