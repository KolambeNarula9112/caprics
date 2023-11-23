import 'package:caprics/colors/colors.dart';
import 'package:caprics/dummyData/dummy_data.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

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
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('My Classes', style: setTextStyle(20, FontWeight.w600),),
                    Text('View all', style: setTextStyle(12, FontWeight.w400),),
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
                  height: 330,
                  child: GridView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: 4,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        crossAxisSpacing: 4,
                        mainAxisSpacing: 4,
                        childAspectRatio: 1.2
                      ),
                      itemBuilder: (context, index) {
                        return Card(
                          surfaceTintColor: Colors.white,
                          color: Colors.white,
                          elevation: 4,
                          child: Column(
                            children: [
                              Flexible(
                                child: AspectRatio(
                                  aspectRatio: 2.0,
                                  child: ClipRRect(
                                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
                                      child: Image.asset('assets/images/schoolEmptyTab.png', fit: BoxFit.fill,)
                                  ),
                                ),
                              ),
                              Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 5),
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text('HTML and CSS for beginners and advance developers', maxLines: 1, overflow: TextOverflow.ellipsis, style: setTextStyle(15, FontWeight.w600),),
                                        Text('Grade 1, Math', maxLines: 1, overflow: TextOverflow.ellipsis, style: setTextStyle(12, FontWeight.w400)),
                                      ]
                                  )
                              ),
                              const Divider(),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            const ImageIcon(
                                                AssetImage('assets/icons/courseCategory.png')
                                            ),
                                            const SizedBox(width: 10,),
                                            Text('Course Category', style: setTextStyle(14, FontWeight.w400)),
                                          ],
                                        ),
                                        const Icon(Icons.check_rounded, size: 22,)
                                      ],
                                    ),
                                    const SizedBox(height: 5),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            const ImageIcon(
                                                AssetImage('assets/icons/mode.png')
                                            ),
                                            const SizedBox(width: 10,),
                                            Text('Online', style: setTextStyle(14, FontWeight.w400)),
                                          ],
                                        ),
                                        const Icon(Icons.check_rounded, size: 22,)
                                      ],
                                    ),
                                    const SizedBox(height: 5),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            const ImageIcon(
                                                AssetImage('assets/icons/duration.png')
                                            ),
                                            const SizedBox(width: 10,),
                                            Text('20 Minutes', style: setTextStyle(14, FontWeight.w400)),
                                          ],
                                        ),
                                        const Icon(Icons.check_rounded, size: 22,)
                                      ],
                                    ),
                                    const SizedBox(height: 5),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            const ImageIcon(
                                                AssetImage('assets/icons/language.png'),
                                            ),
                                            const SizedBox(width: 10,),
                                            Text('Hindi', style: setTextStyle(14, FontWeight.w400)),
                                          ],
                                        ),
                                        const Icon(Icons.check_rounded, size: 22,)
                                      ],
                                    ),
                                  ],
                                ),
                              )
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
