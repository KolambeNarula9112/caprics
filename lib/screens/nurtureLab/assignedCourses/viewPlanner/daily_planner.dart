import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/models/viewPlannerModels/course_planner_by_course_id.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/viewPlanner/get_planner_by_course_id.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DailyPlanner extends StatefulWidget {
  final CourseModel course;
  const DailyPlanner({required this.course, super.key});

  @override
  State<DailyPlanner> createState() => _DailyPlannerState();
}

class _DailyPlannerState extends State<DailyPlanner> {

  late CourseModel course;
  late CourseDetailsModel courseDetails;
  List<CoursePlannerByCourseIdModel> coursePlanner = [];
  CoursePlannerByCourseIdModel? currentPlanner;
  bool dataFetched = false;
  String isSelected = 'Day1' ;
  List expendableList = [
    {
      'titleImage': 'assets/images/media1.png',
      'title': "Maths",
    },
    {
      'titleImage': 'assets/images/media2.png',
      'title': "English",
    },
    {
      'titleImage': 'assets/images/media1.png',
      'title': "Maths",
    },
    {
      'titleImage': 'assets/images/media1.png',
      'title': "Maths",
    },
  ];
  List skillList = [
    {
      'image': 'assets/svgIcons/skills_image.png',
      'color': '#FF00AE'
    },
    {
      'image': 'assets/svgIcons/skills_image.png',
      'color': '#4E05FF'
    },
    {
      'image': 'assets/svgIcons/skills_image.png',
      'color': '#F91300'
    },
  ];
  List relatedList = [
    {
      'image': 'assets/svgIcons/skills_image.png',
      'color': '#FF00AE',
      'title': '3 Learnings'
    },
    {
      'image': 'assets/svgIcons/skills_image.png',
      'color': '#4E05FF',
      'title': '3 Learnings'
    },
    {
      'image': 'assets/svgIcons/skills_image.png',
      'color': '#F91300',
      'title': '3 Learnings'
    },
  ];
  List tagList = [
    {
      'tagItem': "Day1",
    },
    {
      'tagItem': "Day2",
     // 'selected': false
    },
    {
      'tagItem': "Day3",
      //'selected': false
    },
    {
      'tagItem': "Day4",
      //'selected': false
    },
    {
      'tagItem': "Day5",
     // 'selected': false
    },

  ];

  List uniqueDays = [];

  List<ExpandableController> expandableControllerList = [];

  @override
  void initState() {
    super.initState();
    course = widget.course;
    getCourseDetails(context, course.id).then((value) {
      courseDetails = value;
    });
    getPlannerByCourseId(course.id).then((value) {
      if(value != 'failed') {
        coursePlanner = value;
        for(CoursePlannerByCourseIdModel item in value) {
          for(Details detail in (item.details ?? [])) {
            if(!uniqueDays.contains(detail.day)) {
              uniqueDays.add(detail.day);
            }
          }
        }
        currentPlanner = value[0];
        dataFetched = true;
        setState(() {});
      } else {
        showSnackbar(context, 'error!');
        popScreen(context);
      }
    });
    for (int i = 0; i < expendableList.length; i++) {
      expandableControllerList.add(ExpandableController());
    }
  }

  getSubtopics() {
    for(Details detail in (currentPlanner?.details ?? [])) {
      if(detail.day == isSelected) {

      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, course.name, back: true, filter: true, filterFunction: filterFunction ),
      body: dataFetched?
      SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [
                Container(
                  color: appColorCream.withOpacity(.50),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                          visualDensity: const VisualDensity(horizontal: -4,vertical: -4),
                          onPressed: (){
                            if(coursePlanner.length>1) {
                              if(coursePlanner.indexOf(currentPlanner!) > 0){
                                currentPlanner = coursePlanner[coursePlanner.indexOf(currentPlanner!)-1];
                                setState(() {});
                              }
                            }
                          },
                          icon: const Icon(Icons.arrow_left_outlined,size: 40,)
                      ),
                      Text((currentPlanner?.id ?? '').toString(),style: setTextStyle(16, FontWeight.w600),),
                      IconButton(
                        visualDensity: const VisualDensity(horizontal: -4,vertical: -4),
                          onPressed: () {
                            if(coursePlanner.length>1) {
                              if(coursePlanner.indexOf(currentPlanner!) < (coursePlanner.length -1)){
                                currentPlanner = coursePlanner[coursePlanner.indexOf(currentPlanner!)+1];
                                setState(() {});
                              }
                            }
                          },
                          icon: const Icon(Icons.arrow_right_outlined, size: 40)
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Wrap(
                      spacing: 12,
                      children: uniqueDays.map((day) {
                        // var tagItem = day;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              isSelected = day;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                color: isSelected != day
                                    ? Colors.white
                                    : appColorYellow,
                                border: Border.all(color: appColorYellow, width: 1),
                                borderRadius: BorderRadius.circular(20)
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                            child: Text(
                              day,
                              style: setTextStyle(12, FontWeight.w600),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                ListView.builder(
                  itemCount: expendableList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final  expendableItem = expendableList[index];
                    return Padding(
                      padding: const EdgeInsets.only(top: 0, bottom: 10, left: 0, right: 0),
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
                            ]
                        ),
                        child: ExpandablePanel(
                            controller: expandableControllerList[index]..addListener(() {
                              setState(() {});
                            }),
                            theme: const ExpandableThemeData(
                                hasIcon: false,
                                useInkWell: false,
                                animationDuration: Duration(milliseconds: 200)),
                            header: Container(
                              decoration: BoxDecoration(
                                borderRadius: expandableControllerList[index].expanded
                                    ? const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))
                                    : BorderRadius.circular(10),
                                color: appColorSeaBlueLight,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(top: 5,bottom: 5,right: 10,left: 10),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Flexible(
                                            child: Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                SizedBox(
                                                  width:  50,
                                                  height: 45,
                                                  child: ClipRRect(
                                                      borderRadius: BorderRadius.circular(8),
                                                      child: Image.asset(expendableItem['titleImage'],fit: BoxFit.cover,)
                                                  ),
                                                ),
                                                const SizedBox(width: 15,),
                                                Text(
                                                  expendableItem['title'],
                                                  style: setTextStyle(14, FontWeight.w600),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Text('20 min',style: setTextStyle(12, FontWeight.w500),),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                            child: GestureDetector(
                                              onTap: (){
                                              },
                                              child: const Icon(
                                                Icons.check_circle,
                                                color: (Colors.green),
                                                size: 18,
                                              ),
                                            ),
                                          ),
                                          expandableControllerList[index].expanded
                                              ? const Icon(Icons.keyboard_arrow_up_rounded,)
                                              : const Icon(Icons.keyboard_arrow_down_rounded,),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            collapsed: Container(),
                            expanded: Padding(
                              padding: const EdgeInsets.only(top:5,bottom: 5,left: 10,right: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Text(
                                      'Sub-Topic ',
                                      style: setTextStyle(11, FontWeight.w500,),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Flexible(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 5),
                                      child: Text(
                                        'Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehicula donec vehicula placerat tortor.Lorem ipsum dolor sit amet consectetur.',
                                        style: setTextStyle(9, FontWeight.w500,appColorBlack.withOpacity(.50)),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        'Skills',
                                        style: setTextStyle(11, FontWeight.w600,),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(width: 30),
                                      Expanded(
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Wrap(
                                              spacing: 8,
                                              children: skillList.map((skill) {
                                                return Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(20),
                                                    color: getColorFromHexString(skill['color']).withOpacity(.20)
                                                  ),
                                                  padding: const EdgeInsets.all(1),
                                                  child: Container(
                                                    decoration: const BoxDecoration(
                                                      shape: BoxShape.circle,
                                                    ),
                                                    height: 30,
                                                    padding: const EdgeInsets.all(5),
                                                    child: ClipRRect(
                                                      borderRadius: BorderRadius.circular(100),
                                                      child: Image.asset(skill['image'],color: getColorFromHexString(skill['color'])
                                                      //Image.network(skill['image']),
                                                    ),
                                                  ),
                                                  ),
                                                );
                                              }).toList()),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 15),
                                    child: Row(
                                      children: [
                                        Text(
                                          'Multiple Intelligence',
                                          style: setTextStyle(11, FontWeight.w600,),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(width: 30),
                                        Expanded(
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Wrap(
                                                spacing: 8,
                                                children: skillList.map((skill) {
                                                  return Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(20),
                                                      color: getColorFromHexString(skill['color']).withOpacity(.20)
                                                    ),
                                                    padding: const EdgeInsets.all(1),
                                                    child: Container(
                                                      decoration: const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                      ),
                                                      height: 30,
                                                      padding: const EdgeInsets.all(5),
                                                      child: ClipRRect(
                                                        borderRadius: BorderRadius.circular(100),
                                                        child: Image.asset(skill['image'],color: getColorFromHexString(skill['color'])
                                                        //Image.network(skill['image']),
                                                      ),
                                                    ),
                                                    ),
                                                  );
                                                }).toList()),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  Row(
                                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Related Courses', style: setTextStyle(11, FontWeight.w600)),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Wrap(
                                              spacing: 8,
                                              children: relatedList.map((e) => Container(
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(20),
                                                    color: getColorFromHexString(e['color']).withOpacity(.20)
                                                ),
                                                child: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: getColorFromHexString(e['color']).withOpacity(.30)
                                                      ),
                                                      height: 28,
                                                      padding: const EdgeInsets.all(5),
                                                      child: ClipRRect(
                                                          borderRadius: BorderRadius.circular(100),
                                                          child: Image.asset(e['image'],color: getColorFromHexString(e['color'])
                                                        //  Image.network(Constants.capricsUploadsAPI + (e.categoryId!.logo ?? ''))),
                                                    ),
                                                      ),),
                                                    const SizedBox(width: 4),
                                                    Flexible(
                                                      child: Text(
                                                        e['title'],
                                                        style: setTextStyle(9, FontWeight.w500),
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 8),
                                                  ],
                                                ),
                                              ))
                                                  .toList() ??
                                                  []),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            )
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ):
      Center(child: getCircularProgressIndicator()),
    );
  }

  filterFunction(){

  }
}
