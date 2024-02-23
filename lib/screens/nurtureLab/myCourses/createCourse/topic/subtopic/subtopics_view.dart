import 'package:caprics/models/courseModels/subtopic.dart';
import 'package:caprics/models/createCourseModels/new_course_model.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/topic/subtopic/add_or_update_subtopic.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/topic/subtopic/content/add_tabs.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/subtopic/delete_subtopic.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/get_subtopics_by_topic_provider.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/custom_popup_menu_item.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SubtopicsView extends StatefulWidget {
  final NewCourseModel newCourse;
  final String topicName, topicId;
  const SubtopicsView({required this.newCourse, required this.topicName, required this.topicId, super.key});

  @override
  State<SubtopicsView> createState() => _SubtopicsViewState();
}

class _SubtopicsViewState extends State<SubtopicsView> {
  List moreItemList = ['Delete', 'Edit', 'View Content'];
  List<SubtopicModel> subtopics = [];
  
  @override
  void initState() {
    super.initState();
    Provider.of<SubtopicsByTopicProvider>(context, listen: false).getSubtopicsByTopic(widget.topicId);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SubtopicsByTopicProvider>(
      builder: (context, value, child) {
        return SafeArea(
          child: Scaffold(
            backgroundColor: Colors.white,
            body: CustomScrollView(
              slivers: [
                getBackButtonSliverAppBar(context, widget.topicName, addYellowActionableButton: true, addYellowButtonTitle: 'Sub-Topic', addYellowButtonOnTap: (){nextScreen(context, AddOrUpdateSubtopic(widget.newCourse, widget.topicId));}),
                value.subtopics.isEmpty?
                SliverToBoxAdapter(child: Center(child: Text('Create subtopic for the topic!', style: setTextStyle(18, FontWeight.w500),))):
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: value.subtopics.length,
                      padding: const EdgeInsets.all(0),
                      itemBuilder: (context, index) {
                        var currentSubtopic = value.subtopics[index];
                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                nextScreen(context, AddTabs(subtopicId: currentSubtopic.id, subtopicName: currentSubtopic.name));
                              },
                              child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      border: Border.all(color: const Color.fromRGBO(197, 197, 197, 1))
                                  ),
                                  padding: const EdgeInsets.only(left: 15, bottom: 11),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(currentSubtopic.name, style: setTextStyle(16, FontWeight.w500),),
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
                                              return moreItemList.map((e) {
                                                int index = moreItemList.indexOf(e);
                                                onDelete() {
                                                  deleteSubtopic(context, widget.topicId, currentSubtopic.id);
                                                  Navigator.pop(context);
                                                }

                                                onEdit() {
                                                  // Navigator.pop(context);
                                                  nextScreenReplacement(context, AddOrUpdateSubtopic(widget.newCourse, widget.topicId, subtopicId: currentSubtopic.id, isPatch: true,));
                                                }

                                                onViewContent() {
                                                  Navigator.pop(context);
                                                  nextScreen(context, AddTabs(subtopicId: currentSubtopic.id, subtopicName: currentSubtopic.name,));
                                                }

                                                return CustomPopupMenuItem(
                                                  e,
                                                  onTap: e == 'Delete'? onDelete: (e == 'Edit'? onEdit: onViewContent),
                                                  index: index,
                                                  length: moreItemList.length,
                                                );
                                              }).toList();
                                            },
                                            onSelected: (val) {
                                              showSnackbar(context, 'selected item: $val');
                                              debugPrint('hhhh');
                                            },
                                          ),
                                        ],
                                      ),
                                      Text(
                                        // 'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard ',
                                        currentSubtopic.description,
                                        style: setTextStyle(13, FontWeight.w400),
                                      )
                                    ],
                                  )
                              ),
                            ),
                            const SizedBox(height: 15,)
                          ],
                        );
                      },
                    ),
                  )
                )
              ],
            ),
          ),
        );
      },
    );

  }
}
