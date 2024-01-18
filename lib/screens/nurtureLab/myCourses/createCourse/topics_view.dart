import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/courseModels/methodologies.dart';
import 'package:caprics/models/courseModels/skills.dart';
import 'package:caprics/models/courseModels/topic.dart';
import 'package:caprics/models/createCourseModels/new_course_model.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_topic.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/get_methodologies.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/get_skills.dart';
import 'package:caprics/stateManagementProviders/get_topics_by_course_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/custom_popup_menu_item.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TopicsView extends StatefulWidget {
  final NewCourseModel newCourse;
  const TopicsView({required this.newCourse, super.key});

  @override
  State<TopicsView> createState() => _TopicsViewState();
}

class _TopicsViewState extends State<TopicsView> {
  List moreItemList = ['Delete', 'Edit', 'View Content'];
  List<TopicModel> topics = [];
  List<SkillsModel> skills = [];
  List<MethodologyModel> methodologies = [];

  @override
  void initState() {
    super.initState();
    getSkills().then((value) {
      skills = value;
      setState(() {});
    });
    getMethodologies().then((value) {
      methodologies = value;
      setState(() {});
    });
    Provider.of<TopicsByCourseProvider>(context, listen: false).getTopicsByCourse(widget.newCourse.id);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TopicsByCourseProvider>(
      builder: (context, value, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: CustomScrollView(
            slivers: [
              getBackButtonSliverAppBar(context, widget.newCourse.name, addTopicOrSubtopic: true, addTopicOrSubtopicFunction: (){nextScreen(context, AddTopic(newCourse: widget.newCourse));}, topOrSubtopic: 'Topic'),
              (value.topics.isEmpty)?
              SliverToBoxAdapter(child: Center(child: Text('Create topic for the course!', style: setTextStyle(18, FontWeight.w500),))):
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: value.topics.length,
                    padding: const EdgeInsets.all(0),
                    itemBuilder: (context, index) {
                      List<SkillsModel> topicAssignedSkills = [];
                      List<MethodologyModel> topicAssignedMethodologies = [];
                      var currentTopic = value.topics[index];
                      for (var skillId in value.topics[index].skills) {
                        for (var skill in skills) {
                          if (skillId == skill.id) {
                            topicAssignedSkills.add(skill);
                            break;
                          }
                        }
                      }
                      for (var methodologyId in value.topics[index].methodologies) {
                        for (var methodology in methodologies) {
                          if (methodologyId == methodology.id) {
                            topicAssignedMethodologies.add(methodology);
                            break;
                          }
                        }
                      }
                      return Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                borderRadius:
                                BorderRadius.circular(15),
                                border: Border.all(color: const Color.fromRGBO(197, 197, 197, 1))),
                            padding: const EdgeInsets.only(left: 15, bottom: 11),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      currentTopic.topicName,
                                      style: setTextStyle(16, FontWeight.w600),
                                    ),
                                    PopupMenuButton(
                                      surfaceTintColor: Colors.white,
                                      offset: const Offset(-10, 0),
                                      enableFeedback: false,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                      position: PopupMenuPosition.under,
                                      itemBuilder: (context) {
                                        return moreItemList.map((e) =>
                                            CustomPopupMenuItem(e)).toList();
                                      },
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                if (currentTopic.skills.isNotEmpty)
                                  Column(
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          ImageIcon(
                                            const AssetImage('assets/icons/skill.png'),
                                            color: appColorYellow,
                                            size: 25,
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Wrap(
                                                spacing: 0,
                                                children: topicAssignedSkills.map((skill) {
                                                  // debugPrint('!@# skill $skill');
                                                  return Tooltip(
                                                    message: skill.name,
                                                    triggerMode: TooltipTriggerMode.tap,
                                                    child: Container(
                                                      height: 40,
                                                      padding: const EdgeInsets.all(5),
                                                      child: Image.network(
                                                          Constants.capricsUploadsAPI + skill.fileName,
                                                          fit: BoxFit.fill
                                                      ),
                                                    ),
                                                  );
                                                }).toList(),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                    ],
                                  ),
                                if (currentTopic.methodologies.isNotEmpty)
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        'assets/icons/methodology.png',
                                        scale: 2.2,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Wrap(
                                            spacing: 0,
                                            children: topicAssignedMethodologies.map((methodology) {
                                              // debugPrint('!@# methodology $methodology');
                                              return Tooltip(
                                                message: methodology.name,
                                                triggerMode: TooltipTriggerMode.tap,
                                                child: Container(
                                                  height: 40,
                                                  padding: const EdgeInsets.all(5),
                                                  child: Image.network(
                                                      Constants.capricsUploadsAPI + methodology.fileName,
                                                      fit: BoxFit.fill
                                                  ),
                                                ),
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 15,
                          )
                        ],
                      );
                    },
                  )
                ),
              )
            ],
          ),
        );
      },
    );

  }
}



