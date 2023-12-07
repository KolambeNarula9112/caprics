import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/widgets/nurtureLab/assigned_courses.dart';
import 'package:caprics/widgets/nurtureLab/my_courses.dart';
import 'package:caprics/widgets/nurtureLab/purchased_courses.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/textWidgets/tab_bar_text.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class NurtureLabScreen extends StatefulWidget {
  const NurtureLabScreen({super.key});

  @override
  State<NurtureLabScreen> createState() => _NurtureLabScreenState();
}

class _NurtureLabScreenState extends State<NurtureLabScreen> with TickerProviderStateMixin {
  late TabController tabController;
  TextStyle selectedStyle = setTextStyle(14, FontWeight.w600, appColorYellow), unselectedStyle = setTextStyle(14, FontWeight.w600);
  String selectedBranch = 'Branch';
  List<String> branchList = ['Branch 1', 'Branch 2', 'Branch 3'];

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
              title: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      'Courses',
                      style: setTextStyle(19.0, FontWeight.w600),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                ],
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: PopupMenuButton(
                      surfaceTintColor: Colors.white,
                      position: PopupMenuPosition.under,
                      child: DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color.fromRGBO(26, 35, 47, 0.2), width: 1)
                            // shape: BoxShape.circle
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10, right: 5, top: 5, bottom: 5),
                            child: Row(
                              children: [
                                Text(selectedBranch, style: setTextStyle(12, FontWeight.w400, const Color.fromRGBO(21, 22, 23, 0.7)),),
                                const SizedBox(width: 5,),
                                const Icon(Icons.keyboard_arrow_down_rounded, size: 20,)
                              ],
                            ),
                          )
                      ),
                      onSelected: (val) {
                        setState(() {
                          selectedBranch = val;
                        });
                      },
                      itemBuilder: (context) {
                        return branchList.map((subject) {
                          return PopupMenuItem(
                              height: 40,
                              value: subject,
                              child: Text(
                                subject,
                                style: setTextStyle(14.0, FontWeight.w400),
                              ));
                        }).toList();
                      },
                  ),
                )
              ],
            )
          ],
          body: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  // width: double.maxFinite,
                  decoration: BoxDecoration(
                    color: appColorYellow.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(100),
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
                        tabBarText('Assigned Courses', 0, tabController.index),
                        tabBarText('My Courses', 1, tabController.index),
                        tabBarText('Purchased Courses', 2, tabController.index),
                      ]
                  ),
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
    );
  }

}
