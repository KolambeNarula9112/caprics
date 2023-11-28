import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/topic_screen_functions.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/nurtureLab/lessonPlanOverview/sub_topic.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class TopicScreen extends StatefulWidget {
  const TopicScreen({super.key});

  @override
  State<TopicScreen> createState() => _TopicScreenState();
}

class _TopicScreenState extends State<TopicScreen> {

  List skills = ['Skill 1', 'Skill 2', 'Skill 3', 'Skill 4', 'Skill 5', 'Skill 6', 'Skill 7'];
  List methodology = ['Method 1', 'Method 2', 'Method 3', 'Method 4'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            getBackButtonSliverAppBar(context, 'HTML & CSS for amateur and advance level', search: true, more: false)
          ],
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Text(
                    'Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehicula donec vehicula placerat tortor.Lorem ipsum dolor sit amet consectetur.',
                    style: setTextStyle(14, FontWeight.w400),
                  ),
                  const SizedBox(height: 20,),
                  Row(
                    children: [
                      Text('Skills', style: setTextStyle(16, FontWeight.w600)),
                      const SizedBox(width: 8), // Add some spacing if needed
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Wrap(
                            spacing: 8,
                            children: skills.map((skill) {
                              final index = skills.indexOf(skill);
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: getSkillsBgColor(index),
                                ),
                                padding: const EdgeInsets.all(2),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: getSkillsIconBgColor(index),
                                      ),
                                      height: 30,
                                      padding: const EdgeInsets.all(5),
                                      child: Image.asset('assets/icons/skill.png', color: getSkillsIconColor(index)),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      skill,
                                      style: setTextStyle(13, FontWeight.w500),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(width: 8),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12,),
                  Row(
                    children: [
                      Text('Methodology', style: setTextStyle(16, FontWeight.w600)),
                      const SizedBox(width: 8), // Add some spacing if needed
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Wrap(
                            spacing: 8,
                            children: methodology.map((method) {
                              final index = methodology.indexOf(method);
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: getMethodologyBgColor(index),
                                ),
                                padding: const EdgeInsets.all(2),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: getMethodologyIconBgColor(index),
                                      ),
                                      height: 30,
                                      padding: const EdgeInsets.all(5),
                                      child: Image.asset('assets/icons/methodology.png', color: getMethodologyIconColor(index)),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      method,
                                      style: setTextStyle(13, FontWeight.w500),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(width: 8),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12,),
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Related', style: setTextStyle(16, FontWeight.w600)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Wrap(
                            spacing: 8,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: appColorLightRed,
                                  // backgroundBlendMode: BlendMode.color
                                ),
                                // padding: const EdgeInsets.all(2),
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
                                    const SizedBox(width: 8,),
                                  ],
                                ),
                              ),
                              Flexible(
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: const Color.fromRGBO(211, 237, 255, 1),
                                  ),
                                  // padding: const EdgeInsets.all(2),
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
                                      Text('1 Topic', style: setTextStyle(13, FontWeight.w500), overflow: TextOverflow.ellipsis,),
                                      const SizedBox(width: 8,),
                                    ],
                                  ),
                                ),
                              ),
                              Flexible(
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: const Color.fromRGBO(169, 251, 218, 1),
                                  ),
                                  // padding: const EdgeInsets.all(2),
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
                                      const SizedBox(width: 8,),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  // const SizedBox(height: 12,),
                  for(int i=0; i<7; i++)
                  GestureDetector(
                    onTap: () {
                      nextScreen(context, const SubTopic());
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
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
                                Text('Sub-topic', style: setTextStyle(16, FontWeight.w600),),
                                const Row(
                                  children: [
                                    Icon(Icons.remove_red_eye, size: 20,),
                                    SizedBox(width: 10,),
                                    Icon(Icons.check_circle, color: Colors.green, size: 18,),
                                    // Icon(Icons.keyboard_arrow_right_rounded, size: 32,),
                                  ],
                                )
                              ],
                            ),
                            Text(
                              'Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehicula donec vehicula placerat tortor.',
                              style: setTextStyle(13, FontWeight.w100),
                              softWrap: true,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 15,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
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
                                      Text('3 Learnings', style: setTextStyle(13, FontWeight.w500), overflow: TextOverflow.ellipsis,),
                                      const SizedBox(width: 4,),
                                    ],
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
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}
