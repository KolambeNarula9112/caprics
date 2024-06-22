import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/downloads/downloaded_course.dart';
import 'package:caprics/widgets/downloads/downloaded_lesson_plan.dart';
import 'package:caprics/widgets/textWidgets/tab_bar_text.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DownloadSubtopicDetails extends StatefulWidget {
  final String topicName;
  final Subtopic subtopic;
  final DownloadedCourse course;
  const DownloadSubtopicDetails({super.key, required this.topicName, required this.subtopic, required this.course});

  @override
  State<DownloadSubtopicDetails> createState() => _DownloadSubtopicDetailsState();
}

class _DownloadSubtopicDetailsState extends State<DownloadSubtopicDetails> with SingleTickerProviderStateMixin {
  late DownloadedCourse course;
  late Subtopic subtopic;
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    course = widget.course;
    subtopic = widget.subtopic;
    tabController = TabController(length: subtopic.tabs.length, vsync: this);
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
                        Navigator.pop(context);
                      },
                      icon: SvgPicture.asset(
                        'assets/icons/backArrow.svg',
                        height: 18,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                          Row(
                            children: [
                              Text(
                                '${course.courseName} > ',
                                style: setTextStyle(12, FontWeight.w400),
                              ),
                              Text(
                                widget.topicName,
                                style: setTextStyle(12, FontWeight.w400),
                              )
                            ],
                          ),

                        Text(
                          subtopic.subtopicName ?? '',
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
                      tabAlignment: TabAlignment.center,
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
                child: subtopic.tabs.isNotEmpty?
                DownloadedLessonPlan(page: subtopic.tabs[tabController.index].pages):
                const SizedBox.shrink(),
              )
            ],
          ),
        ),
      ),
    );
  }
}
