import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/createCourseModels/new_course_model.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_topic.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/custom_popup_menu_item.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class TopicsView extends StatefulWidget {
  final NewCourseModel newCourse;
  const TopicsView({required this.newCourse, super.key});

  @override
  State<TopicsView> createState() => _TopicsViewState();
}

class _TopicsViewState extends State<TopicsView> {
  List moreItemList = ['Delete', 'Edit', 'View Content'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, 'Course Name', addTopicOrSubtopic: true, addTopicOrSubtopicFunction: (){nextScreen(context, AddTopic(newCourse: widget.newCourse));}, topOrSubtopic: 'Topic'),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  for(int i=0;i<2;i++)
                    Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: const Color.fromRGBO(197, 197, 197, 1))
                          ),
                          padding: const EdgeInsets.only(left: 15, bottom: 11),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Topic Name', style: setTextStyle(16, FontWeight.w600),),
                                  PopupMenuButton(
                                    surfaceTintColor: Colors.white,
                                    offset: const Offset(-10,0),
                                    enableFeedback: false,
                                    // padding: const EdgeInsets.only(left: 10),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10)
                                    ),
                                    position: PopupMenuPosition.under,
                                    itemBuilder: (context) {
                                      return moreItemList.map((e) => CustomPopupMenuItem(e)).toList();
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8,),
                              Row(
                                children: [
                                  ImageIcon(const AssetImage('assets/icons/skill.png'), color: appColorYellow, size: 20,),
                                  const SizedBox(width: 10,),
                                  Text('Skills', style: setTextStyle(15, FontWeight.w500, appColorYellow),)
                                ],
                              ),
                              const SizedBox(height: 8,),
                              Row(
                                children: [
                                  Image.asset('assets/icons/methodology.png', scale: 2.9,),
                                  const SizedBox(width: 10,),
                                  Text('Methodology', style: setTextStyle(15, FontWeight.w500),)
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15,)
                      ],
                    )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}



