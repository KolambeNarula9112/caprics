import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_subtopic.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/custom_popup_menu_item.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class SubtopicsView extends StatefulWidget {
  const SubtopicsView({super.key});

  @override
  State<SubtopicsView> createState() => _SubtopicsViewState();
}

class _SubtopicsViewState extends State<SubtopicsView> {
  List moreItemList = ['Delete', 'Edit', 'View Content'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: CustomScrollView(
          slivers: [
            getBackButtonSliverAppBar(context, 'Topic Name', addTopicOrSubtopic: true, topOrSubtopic: 'Sub-Topic', addTopicOrSubtopicFunction: (){nextScreen(context, const AddSubtopic());}),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    for(int i=0;i<4;i++)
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
                                      Text('Subtopic Name', style: setTextStyle(16, FontWeight.w500),),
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
                                  Text(
                                    'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard ',
                                    style: setTextStyle(13, FontWeight.w400),
                                  )
                                ],
                              )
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
      ),
    );
  }
}
