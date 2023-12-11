import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/courseOverviewModels/course_overview.dart';
import 'package:caprics/screens/nurtureLab/lessonPlanOverview/topic_screen.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/lessonPlanOverview/lesson_plan_overview.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class LessonPlanOverview extends StatefulWidget {
  const LessonPlanOverview({super.key});

  @override
  State<LessonPlanOverview> createState() => _LessonPlanOverviewState();
}

class _LessonPlanOverviewState extends State<LessonPlanOverview> {
  late final Future post;
  ExpandableController expandableController = ExpandableController();
  String? selectedClass ,
      selectedSubject;
  List<String> classList = ['Class 1', 'Class 2', 'Class 3'];
  List<String> subjectList = [
    'English',
    'Urdu',
    'Maths',
    'Physics',
    'Art'
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    post = lessonPlanOverview(context);
    // debugPrint('lesson plan: ${Constants.lessonPlanCategory}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:
      FutureBuilder(
        future: post,
        builder: (context, snapshot) {
          if(snapshot.hasError || snapshot.data.toString() == 'error'){
            return const Center(child: Text('Failed to load Lesson Plan Overview!'),);
          }
          else if(!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator(),);
          }
          else {
            List<CourseOverviewModel> courseOverview = snapshot.data;
            List courseNameList = [];
            for(int index = 0; index<courseOverview.length; index++){
              for(int i=0 ;i<courseOverview[index].overview.length;i++){
                if(courseOverview[index].overview[i].categoryId == Constants.lessonPlanCategoryId){
                  for(int j=0; j<courseOverview[index].overview[i].courses.length; j++){
                    debugPrint('course name: ${courseOverview[index].overview[i].courses[j].name}');
                    courseNameList.add(courseOverview[index].overview[i].courses[j].name);
                    // if(!courseNameList.contains(courseOverview[index].overview[i].courses[j].name)) {
                    //
                    //
                    // }
                  }
                }
              }
            }

            return SafeArea(
              child: NestedScrollView(
                floatHeaderSlivers: true,
                headerSliverBuilder: (context, innerBoxIsScrolled) => [
                  getBackButtonSliverAppBar(context, 'Lesson Plan Overview', search: true, more: true)
                ],
                body: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              flex: 9,
                              child: DropdownButtonFormField(
                                isExpanded: true,
                                value: selectedClass,
                                menuMaxHeight: 150,
                                hint: Text(
                                  'Class',
                                  style: setTextStyle(12.0, FontWeight.w700, Colors.grey),
                                ),
                                icon: const Icon(Icons.keyboard_arrow_down),
                                items: classList.map((String item) {
                                  return DropdownMenuItem(
                                      value: item,
                                      child: Text(
                                        item,
                                        style:
                                        setTextStyle(14.0, FontWeight.w400),
                                      ));
                                }).toList(),
                                onChanged: (String? gender) {
                                  setState(() {
                                    selectedClass = gender!;
                                  });
                                },
                                validator: (String? loc){
                                  //debugPrint('location: $loc');
                                  if(loc == null){
                                    return 'Please select a gender.';
                                  }
                                  return null;
                                },
                                decoration: textInputDecoration.copyWith(
                                ),
                              ),
                            ),
                            const Expanded(flex: 1, child: SizedBox()),
                            Expanded(
                              flex: 9,
                              child: DropdownButtonFormField(
                                isExpanded: true,
                                value: selectedSubject,
                                menuMaxHeight: 150,
                                hint: Text(
                                  'Subject',
                                  style: setTextStyle(12.0, FontWeight.w700, Colors.grey),
                                ),
                                icon: const Icon(Icons.keyboard_arrow_down),
                                items: subjectList.map((String item) {
                                  return DropdownMenuItem(
                                      value: item,
                                      child: Text(
                                        item,
                                        style:
                                        setTextStyle(14.0, FontWeight.w400),
                                      ));
                                }).toList(),
                                onChanged: (String? lang) {
                                  setState(() {
                                    selectedSubject = lang!;
                                  });
                                },
                                validator: (String? loc){
                                  //debugPrint('location: $loc');
                                  if(loc == null){
                                    return 'Please select a language.';
                                  }
                                  return null;
                                },
                                decoration: textInputDecoration.copyWith(
                                ),
                              ),
                            )
                          ],
                        ),
                        ListView.builder(
                            shrinkWrap: true,
                            itemCount: courseNameList.length,
                            itemBuilder: (context, index){
                              return Padding(
                                padding: const EdgeInsets.only(top: 20, bottom: 10),
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            offset: const Offset(0, 1),
                                            blurRadius: 4,
                                            spreadRadius: 0.5
                                        )
                                      ]
                                  ),
                                  child: ExpandablePanel(
                                      controller: expandableController..addListener(() {
                                        setState(() {});
                                      }),
                                      theme: const ExpandableThemeData(
                                          hasIcon: false,
                                          useInkWell: false,
                                          animationDuration: Duration(milliseconds: 200)
                                      ),
                                      header: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: expandableController.expanded? const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)) : BorderRadius.circular(10),
                                          color: appColorCream,
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  expandableController.expanded? const Icon(Icons.keyboard_arrow_up_rounded, ): const Icon(Icons.keyboard_arrow_down_rounded, ),
                                                  const SizedBox(width: 8,),
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(courseNameList[index], style: setTextStyle(16, FontWeight.w600),),
                                                      Text('2 Topics', style: setTextStyle(14, FontWeight.w400),),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  const Icon(Icons.access_time_rounded, size: 18,),
                                                  const SizedBox(width: 5,),
                                                  Text('20 min', style: setTextStyle(14, FontWeight.w400),),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                      collapsed: Container(),
                                      expanded: Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
                                        child: Column(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                nextScreen(context, const TopicScreen());
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(10),
                                                    border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1))
                                                ),
                                                padding: const EdgeInsets.all(10),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text('Topic 2', style: setTextStyle(16, FontWeight.w500),),
                                                        Text('3 Sub-topics', style: setTextStyle(13, FontWeight.w400),)
                                                      ],
                                                    ),
                                                    const Row(
                                                      children: [
                                                        Icon(Icons.remove_red_eye, size: 20,),
                                                        SizedBox(width: 10,),
                                                        Icon(Icons.check_circle, color: Colors.green, size: 18,),
                                                        Icon(Icons.keyboard_arrow_right_rounded, size: 32,),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 10,),
                                            GestureDetector(
                                              onTap: () {
                                                nextScreen(context, const TopicScreen());
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(10),
                                                    border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1))
                                                ),
                                                padding: const EdgeInsets.all(10),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Text('Topic 2', style: setTextStyle(16, FontWeight.w500),),
                                                            Text('3 Sub-topics', style: setTextStyle(13, FontWeight.w400),)
                                                          ],
                                                        ),
                                                        const Row(
                                                          children: [
                                                            Icon(Icons.remove_red_eye, size: 20,),
                                                            SizedBox(width: 10,),
                                                            Icon(Icons.check_circle, color: Colors.green, size: 18,),
                                                            Icon(Icons.keyboard_arrow_right_rounded, size: 32,),
                                                          ],
                                                        )
                                                      ],
                                                    ),
                                                    const SizedBox(height: 15,),
                                                    Row(
                                                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Flexible(
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(20),
                                                              color: appColorLightRed,
                                                              // backgroundBlendMode: BlendMode.color
                                                            ),
                                                            padding: const EdgeInsets.all(2),
                                                            child: Row(
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: [
                                                                Container(
                                                                  decoration: const BoxDecoration(
                                                                    shape: BoxShape.circle,
                                                                    color: Color.fromRGBO(255, 226, 226, 1),
                                                                  ),
                                                                  height: 35,
                                                                  padding: const EdgeInsets.all(5),
                                                                  child: Image.asset('assets/icons/learningsCount.png'),
                                                                ),
                                                                const SizedBox(width: 4,),
                                                                Flexible(child: Text('3 Learnings', style: setTextStyle(13, FontWeight.w500), overflow: TextOverflow.ellipsis,)),
                                                                const SizedBox(width: 4,),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(width: 5,),
                                                        Flexible(
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(20),
                                                              color: const Color.fromRGBO(211, 237, 255, 1),
                                                            ),
                                                            padding: const EdgeInsets.all(2),
                                                            child: Row(
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: [
                                                                Container(
                                                                  decoration: const BoxDecoration(
                                                                    shape: BoxShape.circle,
                                                                    color: Color.fromRGBO(181, 223, 253, 1),
                                                                  ),
                                                                  height: 35,
                                                                  padding: const EdgeInsets.all(5),
                                                                  child: Image.asset('assets/icons/topicCount.png'),
                                                                ),
                                                                const SizedBox(width: 4,),
                                                                Flexible(child: Text('1 Topic', style: setTextStyle(13, FontWeight.w500), overflow: TextOverflow.ellipsis,),),
                                                                const SizedBox(width: 4,),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(width: 5,),
                                                        Flexible(
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(20),
                                                              color: const Color.fromRGBO(169, 251, 218, 1),
                                                            ),
                                                            padding: const EdgeInsets.all(2),
                                                            child: Row(
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: [
                                                                Container(
                                                                  decoration: const BoxDecoration(
                                                                    shape: BoxShape.circle,
                                                                    color: Color.fromRGBO(206, 249, 219, 1),
                                                                  ),
                                                                  height: 35,
                                                                  padding: const EdgeInsets.all(5),
                                                                  child: Image.asset('assets/icons/courseCount.png'),
                                                                ),
                                                                const SizedBox(width: 4,),
                                                                Flexible(child: Text('2 Course', style: setTextStyle(13, FontWeight.w500), overflow: TextOverflow.ellipsis,)),
                                                                const SizedBox(width: 4,),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(height: 10,),
                                            GestureDetector(
                                              onTap: () {
                                                nextScreen(context, const TopicScreen());
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(10),
                                                    border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1))
                                                ),
                                                padding: const EdgeInsets.all(10),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Text('Topic 2', style: setTextStyle(16, FontWeight.w500),),
                                                            Text('3 Sub-topics', style: setTextStyle(13, FontWeight.w400),)
                                                          ],
                                                        ),
                                                        const Row(
                                                          children: [
                                                            Icon(Icons.remove_red_eye, size: 20,),
                                                            SizedBox(width: 10,),
                                                            Icon(Icons.check_circle, color: Colors.green, size: 18,),
                                                            Icon(Icons.keyboard_arrow_right_rounded, size: 32,),
                                                          ],
                                                        )
                                                      ],
                                                    ),
                                                    const SizedBox(height: 15,),
                                                    Row(
                                                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Flexible(
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(20),
                                                              color: const Color.fromRGBO(211, 237, 255, 1),
                                                            ),
                                                            padding: const EdgeInsets.all(2),
                                                            child: Row(
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: [
                                                                Container(
                                                                  decoration: const BoxDecoration(
                                                                    shape: BoxShape.circle,
                                                                    color: Color.fromRGBO(181, 223, 253, 1),
                                                                  ),
                                                                  height: 35,
                                                                  padding: const EdgeInsets.all(5),
                                                                  child: Image.asset('assets/icons/topicCount.png'),
                                                                ),
                                                                const SizedBox(width: 4,),
                                                                Flexible(child: Text('1 Topic', style: setTextStyle(13, FontWeight.w500), overflow: TextOverflow.ellipsis,),),
                                                                const SizedBox(width: 4,),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(width: 5,),
                                                        Flexible(
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(20),
                                                              color: const Color.fromRGBO(169, 251, 218, 1),
                                                            ),
                                                            padding: const EdgeInsets.all(2),
                                                            child: Row(
                                                              mainAxisSize: MainAxisSize.min,
                                                              children: [
                                                                Container(
                                                                  decoration: const BoxDecoration(
                                                                    shape: BoxShape.circle,
                                                                    color: Color.fromRGBO(206, 249, 219, 1),
                                                                  ),
                                                                  height: 35,
                                                                  padding: const EdgeInsets.all(5),
                                                                  child: Image.asset('assets/icons/courseCount.png'),
                                                                ),
                                                                const SizedBox(width: 4,),
                                                                Flexible(child: Text('2 Course', style: setTextStyle(13, FontWeight.w500), overflow: TextOverflow.ellipsis,)),
                                                                const SizedBox(width: 4,),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      )
                                  ),
                                ),
                              );
                            }
                        ),
                        // for(int i=0; i<courseIdList.length; i++)
                        //   Text(courseIdList.length.toString())
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
