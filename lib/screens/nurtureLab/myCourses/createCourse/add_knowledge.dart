import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/topics_view.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class AddKnowledge extends StatefulWidget {
  const AddKnowledge({super.key});

  @override
  State<AddKnowledge> createState() => _AddKnowledgeState();
}

class _AddKnowledgeState extends State<AddKnowledge> {
  List knowledge = [[]];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, 'Knowledge', addKnowledge: true,
              addKnowledgeFunction: (){knowledge.add([]); setState(() {});}),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            children: [
                              Icon(
                                Icons.check_circle,
                                color: appColorYellow,
                              ),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black)),
                                ),
                              ),
                              Icon(
                                Icons.check_circle,
                                color: appColorYellow,
                              ),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black)),
                                ),
                              ),
                              Icon(
                                Icons.check_circle,
                                color: appColorYellow,
                              ),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black)),
                                ),
                              ),
                              Icon(
                                Icons.check_circle,
                                color: appColorYellow,
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              'Step 1',
                              style: setTextStyle(14, FontWeight.w400),
                            ),
                            const Expanded(child: SizedBox()),
                            Text(
                              'Step 2',
                              style: setTextStyle(14, FontWeight.w400),
                            ),
                            const Expanded(child: SizedBox()),
                            Text(
                              'Step 3',
                              style: setTextStyle(14, FontWeight.w400),
                            ),
                            const Expanded(child: SizedBox()),
                            Text(
                              'Step 4',
                              style: setTextStyle(14, FontWeight.w400),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Column(
                      children: knowledge.map((e) => Column(
                        children: [
                          const SizedBox(height: 15),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Expanded(
                                flex: 12,
                                child: TextFormField(
                                  cursorColor: Colors.black,
                                  decoration: textInputDecoration.copyWith(
                                      hintText: 'Name',
                                      hintStyle: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                                  ),
                                  style: setTextStyle(16.0, FontWeight.w400),
                                  onTap: () {},
                                  validator: (val) {
                                    return null;
                                  },
                                ),
                              ),
                              const Expanded(
                                  flex: 1,
                                  child: SizedBox()),
                              Expanded(
                                flex: 4,
                                child: TextFormField(
                                  cursorColor: Colors.black,
                                  textAlign: TextAlign.center,
                                  decoration: textInputDecoration.copyWith(
                                      hintText: 'Pts',
                                      hintStyle: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                                      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                                  ),
                                  style: setTextStyle(16.0, FontWeight.w400),
                                  onTap: () {},
                                  validator: (val) {
                                    return null;
                                  },
                                ),
                              ),
                              const Expanded(
                                  flex: 1,
                                  child: SizedBox()),
                              GestureDetector(
                                onTap: () {
                                  int index = knowledge.indexOf(e);
                                  knowledge.removeAt(index);
                                  setState(() {});
                                },
                                child: ImageIcon(
                                  const AssetImage('assets/icons/trash.png'),
                                  color: appColorRed,
                                  size: 30,
                                ),
                              ),
                            ],
                          ),
                        ],
                      )).toList()
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    child: yellowRoundedButton(() {
                      nextScreen(context, const TopicsView());
                    }, 'Save'),
                  ),
                ],
              ),
            ),
          )
        ],
      )
    );
  }
}
