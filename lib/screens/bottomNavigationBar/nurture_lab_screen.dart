import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/nurtureLab/assigned_courses.dart';
import 'package:caprics/widgets/nurtureLab/my_courses.dart';
import 'package:caprics/widgets/nurtureLab/purchased_courses.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class NurtureLabScreen extends StatefulWidget {
  const NurtureLabScreen({super.key});

  @override
  State<NurtureLabScreen> createState() => _NurtureLabScreenState();
}

class _NurtureLabScreenState extends State<NurtureLabScreen> with TickerProviderStateMixin {
  late TabController tabController;
  TextStyle selectedStyle = setTextStyle(14, FontWeight.w600, appColorYellow), unselectedStyle = setTextStyle(14, FontWeight.w600);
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
      // appBar: getBackButtonAppBar(context, 'Courses'),
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            getBackButtonSliverAppBar(context, 'Courses')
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
                        tabBarText('Assigned Courses', 0),
                        tabBarText('My Courses', 1),
                        tabBarText('Purchased Courses', 2),
                      ]
                  ),
                ),

                Flexible(
                  child: TabBarView(
                    controller: tabController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: const [
                      AssignedCourses(),
                      MyCourses(),
                      PurchasedCourses()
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

  tabBarText(title, tab) {
    return Container(
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: tabController.index==tab?appColorYellow: Colors.transparent,
          borderRadius: BorderRadius.circular(100)
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
          child: Text(title, style: setTextStyle(12, tabController.index==tab? FontWeight.w600: FontWeight.w400), textAlign: TextAlign.center,),
        ));
  }
}
