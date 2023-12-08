import 'package:caprics/colors/colors.dart';
import 'package:caprics/dummyData/dummy_data.dart';
import 'package:caprics/screens/nurtureLab/studentProgress/grade_details.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class StudentClassCardsGrid extends StatefulWidget {
  final dynamic title, onTap;
  const StudentClassCardsGrid({required this.title, required this.onTap, super.key});

  @override
  State<StudentClassCardsGrid> createState() => _StudentClassCardsGridState();
}

class _StudentClassCardsGridState extends State<StudentClassCardsGrid> {
  final myClasses = DummyData.dummyClasses;
  String? selectedClass;
  List<String> classList = ['Class 1', 'Class 2', 'Class 3'];

  @override
  void initState() {
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(widget.title, style: setTextStyle(20, FontWeight.w600),),
            PopupMenuButton(
              surfaceTintColor: Colors.white,
              padding: const EdgeInsets.all(0),
              constraints: const BoxConstraints(
                maxHeight: 110
              ),
              position: PopupMenuPosition.under,
              splashRadius: 0.1,
              child: DecoratedBox(
                  decoration: BoxDecoration(
                      color: const Color.fromRGBO(227, 227, 227, 0.3),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color.fromRGBO(26, 35, 47, 0.2), width: 1)
                    // shape: BoxShape.circle
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, right: 5, top: 10, bottom: 10),
                    child: Row(
                      children: [
                        Text(selectedClass?? 'Grade', style: setTextStyle(14, FontWeight.w400, const Color.fromRGBO(21, 22, 23, 0.7)),),
                        const SizedBox(width: 10,),
                        const Icon(Icons.keyboard_arrow_down_rounded, size: 20,)
                      ],
                    ),
                  )
              ),
              onSelected: (val) {
                setState(() {
                  selectedClass = val;
                });
              },
              itemBuilder: (context) {
                return classList.map((subject) {
                  return PopupMenuItem(
                      height: 40,
                      value: subject,
                      child: Text(
                        subject,
                        style: setTextStyle(14.0, FontWeight.w400),
                      ));
                }).toList();
              },
            ),
          ],
        ),
        const SizedBox(height: 10),
        GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: myClasses.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2.3
            ),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  nextScreen(context, const GradeDetails());
                },
                child: Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: getColorLight(index)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(myClasses[index]['grade'].toString(), style: setTextStyle(16, FontWeight.w600),),
                            Container(
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: getColorDark(index),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.withOpacity(0.4),
                                          offset: const Offset(0, 1),
                                          blurRadius: 20,
                                          spreadRadius: 1
                                      )
                                    ]
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Text(myClasses[index]['subGrade'].toString(), style: setTextStyle(14, FontWeight.w600),),
                                )),
                          ],
                        ),
                        Text('${myClasses[index]['noOfStudents']} Students', style: setTextStyle(16, FontWeight.w400),)
                      ],
                    ),
                  ),
                ),
              );
            }
        ),
      ],
    );
  }


  getColorLight(index) {
    Color color = Colors.red;
    switch(index%4){
      case 0: color = appColorPinkGreenLight;
      break;
      case 1: color = appColorBabyPinkLight;
      break;
      case 2: color = appColorYellowGreenLight;
      break;
      case 3: color = appColorSeaBlueLight;
      break;
    }
    return color;
  }

  getColorDark(index) {
    Color color = Colors.red;
    switch(index%4){
      case 0: color = appColorPinkGreenDark;
      break;
      case 1: color = appColorBabyPinkDark;
      break;
      case 2: color = appColorYellowGreenDark;
      break;
      case 3: color = appColorSeaBlueDark;
      break;
    }
    return color;
  }
}
