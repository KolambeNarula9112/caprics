import 'package:caprics/colors/colors.dart';
import 'package:caprics/dummyData/dummy_data.dart';
import 'package:caprics/screens/school/my_classes_view_all.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class SchoolData extends StatefulWidget {
  const SchoolData({super.key});

  @override
  State<SchoolData> createState() => _SchoolDataState();
}

class _SchoolDataState extends State<SchoolData> {
  final schoolData = DummyData.dummySchool;
  final myClasses = DummyData.dummyClasses;
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              height: 100,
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
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(schoolData[0]['name']!, style: setTextStyle(16, FontWeight.w700),),
                            Text(schoolData[0]['description']!, softWrap: true, maxLines: 2, style: setTextStyle(12, FontWeight.w400), overflow: TextOverflow.ellipsis,)
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('My Classes', style: setTextStyle(20, FontWeight.w600),),
                    GestureDetector(
                        onTap: () {
                          nextScreen(context, const MyClassesViewAll());
                        },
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
                      return Container(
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
                      );
                    }
                ),
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('My Courses', style: setTextStyle(20, FontWeight.w600),),
                    Text('View all', style: setTextStyle(12, FontWeight.w400),),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 300,
                  child: GridView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: 4,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        crossAxisSpacing: 4,
                        mainAxisSpacing: 4,
                        childAspectRatio: 1.0
                      ),
                      itemBuilder: (context, index) {
                        return Card(
                          surfaceTintColor: Colors.white,
                          color: Colors.white,
                          elevation: 4,
                          child: Column(
                            children: [
                              Flexible(
                                child: Stack(
                                  children: [
                                    AspectRatio(
                                      aspectRatio: 1.5,
                                      child: ClipRRect(
                                          borderRadius: BorderRadius.circular(10),
                                          child: Padding(
                                            padding: const EdgeInsets.all(5.0),
                                            child: Image.asset('assets/images/course.png', fit: BoxFit.fill,),
                                          )
                                      ),
                                    ),
                                    Positioned(
                                      top: 10,
                                      left: 10,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(40),
                                          color: appColorYellow
                                        ),
                                        child: const Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 2),
                                          child: Text('Grade 1'),
                                        ),
                                      ),
                                    ),Positioned(
                                      bottom: 10,
                                      left: 10,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(40),
                                          color: const Color.fromRGBO(255, 231, 247, 1)
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Color.fromRGBO(255, 211, 241, 1)
                                              ),
                                              height: 32,
                                              padding: const EdgeInsets.all(8),
                                              child: Image.asset('assets/icons/category.png', fit: BoxFit.fill,),
                                            ),
                                            const SizedBox(width: 8,),
                                            Text('Category 1', style: setTextStyle(12, FontWeight.w500),),
                                            const SizedBox(width: 8,)
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 5),
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Flexible(child: Text('What are things made of', maxLines: 1, overflow: TextOverflow.ellipsis, style: setTextStyle(15, FontWeight.w600),)),
                                            Container(
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(26),
                                                color: const Color.fromRGBO(141, 205, 251, 1)
                                              ),
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                              child: Text('Physics', style: setTextStyle(12, FontWeight.w500),),
                                            )
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            SvgPicture.asset('assets/icons/duration.svg', height: 18,),
                                            const SizedBox(width: 10,),
                                            Text('20 Minutes', style: setTextStyle(12, FontWeight.w400)),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            CircularPercentIndicator(
                                              radius: 22.0,
                                              lineWidth: 6.0,
                                              percent: 0.25,
                                              center: Text("25%", style: setTextStyle(12, FontWeight.w500, appColorGreen),),
                                              progressColor: appColorGreen,
                                              backgroundColor: const Color.fromRGBO(155, 155, 155, 1),
                                            ),
                                          ],
                                        ),

                                      ]
                                  )
                              ),
                            ],
                          ),
                        );
                      }
                    ),
                )
              ],
            ),
          )
        ],
      ),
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
