import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/nurtureLab/lessonPlanOverview/topic_screen.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/class_completion.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class UpdateProgress extends StatefulWidget {
  const UpdateProgress({super.key});

  @override
  State<UpdateProgress> createState() => _UpdateProgressState();
}

class _UpdateProgressState extends State<UpdateProgress> {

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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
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
                  for(int i=0; i<11; i++)
                    Padding(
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
                                            Text('Course Name', style: setTextStyle(16, FontWeight.w600),),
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
                                  Row(
                                    // mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(
                                        child: Text('HTML & CSS for amateur and advance level',
                                          style: setTextStyle(15, FontWeight.w500),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: 20,),
                                      const Row(
                                        children: [
                                          ImageIcon(AssetImage('assets/icons/link.png'), size: 15,),
                                          SizedBox(width: 8,),
                                          Icon(Icons.info, size: 18,),
                                          SizedBox(width: 8,),
                                          Icon(Icons.check_circle, color: Colors.green, size: 18,),
                                        ],
                                      )
                                    ],
                                  ),
                                  const SizedBox(height: 10,),
                                  GestureDetector(
                                    onTap: () {
                                      // nextScreen(context, const TopicScreen());
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1))
                                      ),
                                      padding: const EdgeInsets.all(10),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text('Sub-Topic', style: setTextStyle(16, FontWeight.w500),),
                                              Row(
                                                children: [
                                                  const ImageIcon(AssetImage('assets/icons/link.png'), size: 15,),
                                                  const SizedBox(width: 8,),
                                                  const Icon(Icons.remove_red_eye, size: 18,),
                                                  IconButton(
                                                      onPressed: () {
                                                        showClassCompletionBottomSheet(context);
                                                      },
                                                      visualDensity: const VisualDensity(horizontal: -4.0, vertical: -4.0),
                                                      icon: const Icon(Icons.check_circle, color: Colors.green, size: 18,),
                                                  ),

                                                ],
                                              )
                                            ],
                                          ),
                                          Text('Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehicula donec vehicula placerat tortor.',
                                            style: setTextStyle(13, FontWeight.w400),
                                            softWrap: true, maxLines: 2, overflow: TextOverflow.ellipsis,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10,),
                                  GestureDetector(
                                    onTap: () {
                                      // nextScreen(context, const TopicScreen());
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1))
                                      ),
                                      padding: const EdgeInsets.all(10),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text('Sub-Topic', style: setTextStyle(16, FontWeight.w500),),
                                              Row(
                                                children: [
                                                  const ImageIcon(AssetImage('assets/icons/link.png'), size: 15,),
                                                  const SizedBox(width: 8,),
                                                  const Icon(Icons.remove_red_eye, size: 18,),
                                                  IconButton(
                                                    onPressed: () {
                                                      showClassCompletionBottomSheet(context);
                                                    },
                                                    visualDensity: const VisualDensity(horizontal: -4.0, vertical: -4.0),
                                                    icon: const Icon(Icons.check_circle, color: Colors.green, size: 18,),
                                                  ),

                                                ],
                                              )
                                            ],
                                          ),
                                          Text('Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehicula donec vehicula placerat tortor.',
                                            style: setTextStyle(13, FontWeight.w400),
                                            softWrap: true, maxLines: 2, overflow: TextOverflow.ellipsis,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10,),
                                  GestureDetector(
                                    onTap: () {
                                      // nextScreen(context, const TopicScreen());
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(color: const Color.fromRGBO(45, 45, 69, 0.1))
                                      ),
                                      padding: const EdgeInsets.all(10),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text('Sub-Topic', style: setTextStyle(16, FontWeight.w500),),
                                              Row(
                                                children: [
                                                  const ImageIcon(AssetImage('assets/icons/link.png'), size: 15,),
                                                  const SizedBox(width: 8,),
                                                  const Icon(Icons.remove_red_eye, size: 18,),
                                                  IconButton(
                                                    onPressed: () {
                                                      showClassCompletionBottomSheet(context);
                                                    },
                                                    visualDensity: const VisualDensity(horizontal: -4.0, vertical: -4.0),
                                                    icon: const Icon(Icons.check_circle, color: Colors.green, size: 18,),
                                                  ),

                                                ],
                                              )
                                            ],
                                          ),
                                          Text('Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehicula donec vehicula placerat tortor.',
                                            style: setTextStyle(13, FontWeight.w400),
                                            softWrap: true, maxLines: 2, overflow: TextOverflow.ellipsis,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                        ),
                      ),
                    )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
