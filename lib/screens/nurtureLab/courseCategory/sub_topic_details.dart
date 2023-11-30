import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/widgets/nurtureLab/assigned_courses.dart';
import 'package:caprics/widgets/nurtureLab/my_courses.dart';
import 'package:caprics/widgets/nurtureLab/purchased_courses.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/subTopicDetailsTabs/classroom_activity.dart';
import 'package:caprics/widgets/subTopicDetailsTabs/lesson_plan.dart';
import 'package:caprics/widgets/subTopicDetailsTabs/material_required.dart';
import 'package:caprics/widgets/textWidgets/tab_bar_text.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class SubTopicDetails extends StatefulWidget {
  const SubTopicDetails({super.key});

  @override
  State<SubTopicDetails> createState() => _SubTopicDetailsState();
}

class _SubTopicDetailsState extends State<SubTopicDetails> with SingleTickerProviderStateMixin{
  late TabController tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = TabController(
      length: 3,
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
                children: [
                  Text('Course Name > Topic Name', style: setTextStyle(10, FontWeight.w400),),
                  Text(
                    'Sub-Topic Name',
                    style: setTextStyle(19.0, FontWeight.w600), overflow: TextOverflow.ellipsis,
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
                  // width: double.maxFinite,
                  decoration: BoxDecoration(
                      color: appColorYellow.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(100)
                  ),
                  child: TabBar(
                      controller: tabController,
                      // isScrollable: true,
                      splashFactory: NoSplash.splashFactory,
                      dividerColor: Colors.transparent,
                      indicatorColor: Colors.transparent,
                      indicatorWeight: 0.1,
                      padding: const EdgeInsets.all(5),
                      labelPadding: const EdgeInsets.symmetric(vertical: 0),
                      onTap: (index) {
                        setState(() {

                        });
                      },
                      tabs: [
                        tabBarText('Lesson Plan', 0, tabController.index),
                        tabBarText('Material Required', 1, tabController.index),
                        tabBarText('Classroom Activity', 2, tabController.index),
                      ]
                  ),
                ),

                Flexible(
                  child: TabBarView(
                    controller: tabController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: const [
                      LessonPlan(),
                      MaterialRequired(),
                      ClassroomActivity()
                    ],
                  ),
                )
              ],
            ),
          ),

        ),
      ),
    );
  }
}
