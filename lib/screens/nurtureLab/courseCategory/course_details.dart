import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/topic_screen_functions.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/screens/nurtureLab/courseCategory/sub_topic_details.dart';
import 'package:caprics/widgets/bottomSheets/knowledge.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../models/categoryModels/course.dart';
import '../../../services/common/get_course_details.dart';

class CourseDetails extends StatefulWidget {
  CourseModel course;
  CourseDetails(this.course, {super.key});

  @override
  State<CourseDetails> createState() => _CourseDetailsState();
}

class _CourseDetailsState extends State<CourseDetails> {
  ExpandableController expandableController = ExpandableController();
  List skills = ['Skill 1', 'Skill 2', 'Skill 3', 'Skill 4', 'Skill 5'];
  List methodology = ['Method 1', 'Method 2', 'Method 3', 'Method 4'];

  @override
  initState() {
    getCourseDetails(context, widget.course.id);
    super.initState();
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
              title: Row(
                children: [
                  Expanded(
                      flex: 3,
                      child: Text(
                        'Course Name',
                        style: setTextStyle(19.0, FontWeight.w600),
                      )),
                  const Expanded(child: SizedBox()),
                ],
              ),
              actions: [
                IconButton(
                  visualDensity: const VisualDensity(horizontal: -4.0),
                  onPressed: () {},
                  icon: const Icon(
                    Icons.check_circle,
                    size: 20,
                  ),
                ),
                IconButton(
                  visualDensity: const VisualDensity(horizontal: -4.0),
                  onPressed: () {},
                  icon: const Text(
                    'Skip',
                    style: TextStyle(
                        decoration: TextDecoration.underline,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Poppins'),
                  ),
                ),
                const SizedBox(
                  width: 10,
                )
              ],
            )
          ],
          body: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  height: 280,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Image.asset(
                          'assets/images/course.png',
                          fit: BoxFit.fill,
                        ),
                      ),
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              color: appColorYellow),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 2),
                            child: Text(
                              'Grade 1',
                              style: setTextStyle(10, FontWeight.w500),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        left: 10,
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              color: const Color.fromRGBO(255, 231, 247, 1)),
                          child: Row(
                            children: [
                              Container(
                                decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color.fromRGBO(255, 211, 241, 1)),
                                height: 25,
                                padding: const EdgeInsets.all(5),
                                child: Image.asset(
                                  'assets/icons/category1.png',
                                  fit: BoxFit.fill,
                                ),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text(
                                'Category 1',
                                style: setTextStyle(10, FontWeight.w500),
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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Course Overview',
                            style: setTextStyle(18, FontWeight.w600),
                          ),
                          Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(26),
                                    color:
                                        const Color.fromRGBO(141, 205, 251, 1)),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                child: Text(
                                  'Physics',
                                  style: setTextStyle(10, FontWeight.w500),
                                ),
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Row(
                                children: [
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  const Icon(
                                    Icons.access_time_rounded,
                                    size: 18,
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                    '20 min',
                                    style: setTextStyle(14, FontWeight.w400),
                                  ),
                                ],
                              )
                            ],
                          )
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          'Lorem Ipsum is simply dummy text of the printing and type setting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s,',
                          style: setTextStyle(14, FontWeight.w400),
                          textAlign: TextAlign.justify,
                        ),
                      )
                    ],
                  ),
                ),
                const Divider(),
                for (int i = 0; i < 3; i++)
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 20, bottom: 10, left: 20, right: 20),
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
                          controller: expandableController
                            ..addListener(() {
                              setState(() {});
                            }),
                          theme: const ExpandableThemeData(
                              hasIcon: false,
                              useInkWell: false,
                              animationDuration: Duration(milliseconds: 200)),
                          header: Container(
                            decoration: BoxDecoration(
                              borderRadius: expandableController.expanded
                                  ? const BorderRadius.only(
                                      topLeft: Radius.circular(10),
                                      topRight: Radius.circular(10))
                                  : BorderRadius.circular(10),
                              color: appColorCream,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  left: 15, right: 15, top: 10, bottom: 20),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      expandableController.expanded
                                          ? const Icon(
                                              Icons.keyboard_arrow_up_rounded,
                                            )
                                          : const Icon(
                                              Icons.keyboard_arrow_down_rounded,
                                            ),
                                      const SizedBox(
                                        width: 8,
                                      ),
                                      Text(
                                        'Course Name',
                                        style:
                                            setTextStyle(16, FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        '2 Topics',
                                        style:
                                            setTextStyle(14, FontWeight.w400),
                                      ),
                                      expandableController.expanded
                                          ? const SizedBox.shrink()
                                          : Row(
                                              children: [
                                                const SizedBox(
                                                  width: 5,
                                                ),
                                                const Icon(
                                                  Icons.access_time_rounded,
                                                  size: 18,
                                                ),
                                                const SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '20 min',
                                                  style: setTextStyle(
                                                      14, FontWeight.w400),
                                                ),
                                              ],
                                            )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          collapsed: Container(),
                          expanded: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 15, horizontal: 12),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    const Icon(
                                      Icons.access_time_rounded,
                                      size: 18,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text(
                                      '20 min',
                                      style: setTextStyle(14, FontWeight.w400),
                                    ),
                                    const SizedBox(
                                      width: 12,
                                    ),
                                    const ImageIcon(
                                      AssetImage('assets/icons/link.png'),
                                      size: 15,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                  ],
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 5),
                                  child: Text(
                                    'Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehicula donec vehicula placerat tortor.Lorem ipsum dolor sit amet consectetur.',
                                    textAlign: TextAlign.justify,
                                    style: setTextStyle(12, FontWeight.w500,
                                        const Color.fromRGBO(21, 22, 23, 0.5)),
                                  ),
                                ),
                                const SizedBox(
                                  height: 12,
                                ),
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
                                          spacing: 8,
                                          children: skills.map((skill) {
                                            final index = skills.indexOf(skill);
                                            return Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color:
                                                    getSkillsIconBgColor(index),
                                              ),
                                              height: 26,
                                              padding: const EdgeInsets.all(5),
                                              child: Image.asset(
                                                  'assets/icons/skill.png',
                                                  color: getSkillsIconColor(
                                                      index)),
                                            );
                                          }).toList(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                Row(
                                  children: [
                                    Text('Methodology',
                                        style:
                                            setTextStyle(14, FontWeight.w600)),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Wrap(
                                          spacing: 8,
                                          children: methodology.map((method) {
                                            final index =
                                                methodology.indexOf(method);
                                            return Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color:
                                                    getMethodologyIconBgColor(
                                                        index),
                                              ),
                                              height: 30,
                                              padding: const EdgeInsets.all(5),
                                              child: Image.asset(
                                                  'assets/icons/methodology.png',
                                                  color:
                                                      getMethodologyIconColor(
                                                          index)),
                                            );
                                          }).toList(),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 12,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    nextScreen(
                                        context, const SubTopicDetails());
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: const Color.fromRGBO(
                                                45, 45, 69, 0.1))),
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Sub-Topic',
                                              style: setTextStyle(
                                                  16, FontWeight.w500),
                                            ),
                                            const Row(
                                              children: [
                                                ImageIcon(
                                                  AssetImage(
                                                      'assets/icons/link.png'),
                                                  size: 15,
                                                ),
                                                SizedBox(
                                                  width: 8,
                                                ),
                                                Icon(
                                                  Icons.remove_red_eye,
                                                  size: 18,
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                        Text(
                                          'Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehicula donec vehicula placerat tortor.',
                                          style:
                                              setTextStyle(13, FontWeight.w400),
                                          softWrap: true,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                GestureDetector(
                                  onTap: () {},
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: const Color.fromRGBO(
                                                45, 45, 69, 0.1))),
                                    padding: const EdgeInsets.all(10),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Sub-Topic',
                                              style: setTextStyle(
                                                  16, FontWeight.w500),
                                            ),
                                            const Row(
                                              children: [
                                                ImageIcon(
                                                  AssetImage(
                                                      'assets/icons/link.png'),
                                                  size: 15,
                                                ),
                                                SizedBox(
                                                  width: 8,
                                                ),
                                                Icon(
                                                  Icons.remove_red_eye,
                                                  size: 18,
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                        Text(
                                          'Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehicula donec vehicula placerat tortor.',
                                          style:
                                              setTextStyle(13, FontWeight.w400),
                                          softWrap: true,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )),
                    ),
                  ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  child: GestureDetector(
                    onTap: () {
                      showKnowledgeBottomSheet(context);
                    },
                    child: Container(
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: appColorYellow.withOpacity(0.2)),
                        padding: const EdgeInsets.all(10),
                        child: ImageIcon(
                          const AssetImage('assets/icons/knowledge.png'),
                          color: appColorYellow,
                          size: 40,
                        )),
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
