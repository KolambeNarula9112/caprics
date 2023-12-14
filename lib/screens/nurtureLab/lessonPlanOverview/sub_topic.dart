import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/topic_screen_functions.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/filters.dart';
import 'package:caprics/widgets/nurtureLab/sub_topic_categories/category_1.dart';
import 'package:caprics/widgets/nurtureLab/sub_topic_categories/category_2.dart';
import 'package:caprics/widgets/nurtureLab/sub_topic_categories/category_3.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/textWidgets/tab_bar_text.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../models/categoryModels/course.dart';
import '../../../models/courseOverviewModels/topic_level_model.dart';
import '../../../utility/constants.dart';
import '../../../widgets/bottomSheets/assign_to_class.dart';
import '../courseCategory/course_details.dart';

class SubTopic extends StatefulWidget {
  final List<Categories> categories;
  final CourseModel course;
  SubTopic(this.categories, this.course, {super.key});

  @override
  State<SubTopic> createState() => _SubTopicState();
}

class _SubTopicState extends State<SubTopic> with TickerProviderStateMixin {
  late TabController tabController;
  TextStyle selectedStyle = setTextStyle(14, FontWeight.w600, appColorYellow),
      unselectedStyle = setTextStyle(14, FontWeight.w600);

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  getCategoryWidget() {
    // for (int i = 0; i < widget.categories.length; i++) {
    //   if (widget.categories[i].id == id) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: getColorFromHexString(
              widget.categories[tabController.index].categoryId!.colorCode)),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(2),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.network(
                Constants.capricsUploadsAPI +
                    widget.categories[tabController.index].categoryId!.logo!,
                fit: BoxFit.cover,
                height: 15,
              ),
            ),
          ),
          // Container(
          //   decoration: BoxDecoration(
          //       shape: BoxShape.circle,
          //       color:
          //           getColorFromHexString(widget.categories[i].colorCode)),
          //   height: 25,
          //   padding: const EdgeInsets.all(5),
          //   child: Image.network(
          //     Constants.capricsUploadsAPI + widget.categories[i].logo,
          //     fit: BoxFit.cover,
          //   ),
          // ),
          const SizedBox(
            width: 3,
          ),
          Text(
            widget.categories[tabController.index].categoryId!.name!,
            style: setTextStyle(10, FontWeight.w500),
          ),
          const SizedBox(
            width: 5,
          )
        ],
      ),
    );
    //   }
    // }
    // return const SizedBox.shrink();
  }

  // List categoryWidgets = const [Category1(), Category2(), Category3()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) =>
              [getBackButtonSliverAppBar(context, widget.course.name)],
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Text(
                  //   'Sub-Topic name',
                  //   style: setTextStyle(14, FontWeight.w500),
                  // ),
                  // const SizedBox(
                  //   height: 10,
                  // ),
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
                              padding: EdgeInsets.only(
                                  top: 12, bottom: 12, right: 20),
                              child: ImageIcon(
                                  AssetImage('assets/icons/search.png')),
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
                  const SizedBox(height: 10),
                  Container(
                    // width: double.maxFinite,
                    alignment: Alignment.center,
                    height: 60,
                    decoration: BoxDecoration(
                        color: appColorYellow.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(100)),
                    child: TabBar(
                        controller: tabController,
                        isScrollable: true,
                        splashFactory: NoSplash.splashFactory,
                        dividerColor: Colors.transparent,
                        indicatorColor: Colors.transparent,
                        indicatorWeight: 0.1,
                        padding: const EdgeInsets.all(5),
                        labelPadding: const EdgeInsets.symmetric(horizontal: 0),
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
                          for (int i = 0; i < widget.categories.length; i++)
                            tabBarText(widget.categories[i].categoryId!.name, 0,
                                tabController.index),
                        ]),
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount:
                        widget.categories[tabController.index].courses!.length,
                    itemExtent: 140,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          //todo
                          // nextScreen(context, CourseDetails());
                        },
                        child: Card(
                          surfaceTintColor: Colors.white,
                          color: Colors.white,
                          elevation: 10,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    AspectRatio(
                                      aspectRatio: 1.2,
                                      child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          child: Padding(
                                            padding: const EdgeInsets.all(5.0),
                                            child: widget
                                                        .categories[
                                                            tabController.index]
                                                        .courses![index]
                                                        .fileName !=
                                                    null
                                                ? Image.network(
                                                    Constants
                                                            .capricsUploadsAPI +
                                                        widget
                                                            .categories[
                                                                tabController
                                                                    .index]
                                                            .courses![index]
                                                            .fileName!,
                                                    fit: BoxFit.fill,
                                                  )
                                                : Image.asset('name'),
                                          )),
                                    ),
                                    Positioned(
                                      top: 10,
                                      left: 10,
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(40),
                                            color: appColorYellow),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 5, vertical: 2),
                                          child: Text(
                                            'Grade 1',
                                            style: setTextStyle(
                                                10, FontWeight.w500),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 10,
                                      left: 10,
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(40),
                                            color: getColorFromHexString(widget
                                                .categories[tabController.index]
                                                .categoryId!
                                                .colorCode)),
                                        child: Row(
                                          children: [
                                            getCategoryWidget(),
                                            const SizedBox(
                                              width: 3,
                                            ),
                                            Text(
                                              widget
                                                  .categories[
                                                      tabController.index]
                                                  .categoryId!
                                                  .name!,
                                              style: setTextStyle(
                                                  10, FontWeight.w500),
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Flexible(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 8),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Flexible(
                                                  child: Text(
                                                widget
                                                    .categories[
                                                        tabController.index]
                                                    .courses![index]
                                                    .name!,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: setTextStyle(
                                                    15, FontWeight.w600),
                                              )),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              CircularPercentIndicator(
                                                radius: 15.0,
                                                lineWidth: 3.0,
                                                percent: 0.50,
                                                center: Text(
                                                  "50%",
                                                  style: setTextStyle(
                                                      11,
                                                      FontWeight.w500,
                                                      appColorGreen),
                                                ),
                                                progressColor: appColorGreen,
                                                backgroundColor:
                                                    const Color.fromRGBO(
                                                        155, 155, 155, 1),
                                              ),
                                            ],
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(26),
                                                color: const Color.fromRGBO(
                                                    141, 205, 251, 1)),
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 2),
                                            child: Text(
                                              'Physics 12',
                                              style: setTextStyle(
                                                  12, FontWeight.w500),
                                            ),
                                          ),
                                          const SizedBox(
                                            height: 5,
                                          ),
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                'assets/icons/duration.svg',
                                                height: 15,
                                              ),
                                              const SizedBox(
                                                width: 6,
                                              ),
                                              Text(
                                                  '${widget.categories[tabController.index].courses![index].durationValue} ${widget.categories[tabController.index].courses![index].durationUnit}',
                                                  style: setTextStyle(
                                                      11, FontWeight.w400)),
                                            ],
                                          )
                                        ],
                                      ),
                                      if (widget.categories[tabController.index]
                                          .categoryId!.isAssignedToStudents!)
                                        InkWell(
                                          onTap: () {
                                            showAssignToClassBottomSheet(
                                                context);
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                color: Colors.black),
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 2),
                                            child: Text(
                                              'Assign',
                                              style: setTextStyle(
                                                  15,
                                                  FontWeight.w500,
                                                  Colors.white),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  )
                  // categoryWidgets.elementAt(tabController.index)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
