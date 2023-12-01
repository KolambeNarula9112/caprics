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
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(widget.title, style: setTextStyle(20, FontWeight.w600),),
            GestureDetector(
                onTap: widget.onTap,
                child: Text('View all', style: setTextStyle(12, FontWeight.w400),)),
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
