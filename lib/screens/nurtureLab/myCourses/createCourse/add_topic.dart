import 'package:caprics/dummyData/dummy_data.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/subtopics_view.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class AddTopic extends StatefulWidget {
  const AddTopic({super.key});

  @override
  State<AddTopic> createState() => _AddTopicState();
}

class _AddTopicState extends State<AddTopic> {
  final schoolData = DummyData.dummySchool;
  String selectedSkill = 'Skill',
      selectedMethodology = 'Methodology';
  List<String> skillList = ['Skill', 'Skill 1'],
      methodologyList = ['Methodology'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, 'Add Topic'),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Container(
                    height: 90,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              offset: const Offset(2, 5),
                              blurRadius: 20,
                              spreadRadius: 1
                          )
                        ]
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(schoolData[0]['image']!),
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(schoolData[0]['name']!, style: setTextStyle(14, FontWeight.w600),softWrap: true, maxLines: 2, overflow: TextOverflow.ellipsis,),
                                  Text('Grade 1 Math', style: setTextStyle(12, FontWeight.w400),),
                                  Text(schoolData[0]['description']!, softWrap: true, maxLines: 2, style: setTextStyle(10, FontWeight.w400), overflow: TextOverflow.ellipsis,)
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 15,),
                  Text('Add Your Topic', style: setTextStyle(18, FontWeight.w600),),
                  const SizedBox(height: 15,),
                  TextFormField(
                    cursorColor: Colors.black,
                    decoration: textInputDecoration.copyWith(
                        hintText: 'Topic Name',
                        hintStyle: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                    ),
                    style: setTextStyle(16.0, FontWeight.w400),
                    onTap: () {},
                    validator: (val) {
                      return null;
                    },
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedSkill,
                    buttonStyleData: ButtonStyleData(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.only(right: 10)
                    ),
                    iconStyleData: const IconStyleData(
                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                    hint: Text(
                      '-- select --',
                      style: setTextStyle(
                        12.0, FontWeight.w700, Colors.grey, ),
                    ),
                    items: skillList.map((subject) {
                      return DropdownMenuItem(
                          value: subject,
                          child: Text(
                            subject,
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedSkill = val as String;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedMethodology,
                    buttonStyleData: ButtonStyleData(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.only(right: 10)
                    ),
                    iconStyleData: const IconStyleData(
                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                    hint: Text(
                      '-- select --',
                      style: setTextStyle(
                          12.0, FontWeight.w700, Colors.grey),
                    ),
                    items: methodologyList.map((subject) {
                      return DropdownMenuItem(
                          value: subject,
                          child: Text(
                            subject,
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (changedSubject) {
                      setState(() {
                        selectedMethodology = changedSubject as String;
                      });
                    },
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    child: yellowRoundedButton(() {
                      nextScreenReplacement(context, const SubtopicsView());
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
