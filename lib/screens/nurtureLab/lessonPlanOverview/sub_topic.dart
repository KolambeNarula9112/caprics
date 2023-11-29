import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/filters.dart';
import 'package:caprics/widgets/nurtureLab/assigned_courses.dart';
import 'package:caprics/widgets/nurtureLab/my_courses.dart';
import 'package:caprics/widgets/nurtureLab/purchased_courses.dart';
import 'package:caprics/widgets/nurtureLab/sub_topic_categories/category_1.dart';
import 'package:caprics/widgets/nurtureLab/sub_topic_categories/category_2.dart';
import 'package:caprics/widgets/nurtureLab/sub_topic_categories/category_3.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class SubTopic extends StatefulWidget {
  const SubTopic({super.key});

  @override
  State<SubTopic> createState() => _SubTopicState();
}

class _SubTopicState extends State<SubTopic> with TickerProviderStateMixin{
  late TabController tabController;
  TextStyle selectedStyle = setTextStyle(14, FontWeight.w600, appColorYellow), unselectedStyle = setTextStyle(14, FontWeight.w600);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  List categoryWidgets = [
    Category1(),
    Category2(),
    Category3()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            getBackButtonSliverAppBar(
                context, 'HTML & CSS for amateur and advance level')
          ],
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sub-Topic name', style: setTextStyle(14, FontWeight.w500),),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          decoration: textInputDecoration.copyWith(
                            contentPadding:
                            const EdgeInsets.symmetric(horizontal: 20),
                            hintText: 'Search...',
                            hintStyle: setTextStyle(14, FontWeight.w400),
                            suffixIcon: const Padding(
                              padding:
                              EdgeInsets.only(top: 12, bottom: 12, right: 20),
                              child:
                              ImageIcon(AssetImage('assets/icons/search.png')),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      GestureDetector(
                        onTap: () {
                          showFiltersBottomSheet(context);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: const Color.fromRGBO(26, 35, 47, 0.1),
                                  width: 1),
                              borderRadius: BorderRadius.circular(20)),
                          height: 50,
                          width: 35,
                          // padding: EdgeInsets.all(8),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Image.asset(
                              'assets/icons/filter.png',
                              scale: 1.6,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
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
                          tabBarText('Category 1', 0),
                          tabBarText('Category 2', 1),
                          tabBarText('Category 3', 2),
                        ]
                    ),
                  ),
                  categoryWidgets.elementAt(tabController.index)
                ],
              ),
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
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 0),
          child: Text(title, style: setTextStyle(12, tabController.index==tab? FontWeight.w600: FontWeight.w400), textAlign: TextAlign.center,),
        ));
  }
}
