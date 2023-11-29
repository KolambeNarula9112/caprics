import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class CoursesHorizontalGrid extends StatefulWidget {
  final dynamic title, onTap;
  const CoursesHorizontalGrid({required this.title, required this.onTap, super.key});

  @override
  State<CoursesHorizontalGrid> createState() => _CoursesHorizontalGridState();
}

class _CoursesHorizontalGridState extends State<CoursesHorizontalGrid> {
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
        SizedBox(
          height: 240,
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
                              aspectRatio: 1.6,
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
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2),
                                  child: Text('Grade 1', style: setTextStyle(14, FontWeight.w500),),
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
                                      height: 40,
                                      padding: const EdgeInsets.all(8),
                                      child: Image.asset('assets/icons/category1.png', fit: BoxFit.fill,),
                                    ),
                                    const SizedBox(width: 8,),
                                    Text('Category 1', style: setTextStyle(14, FontWeight.w500),),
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
                                const SizedBox(height: 10,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SvgPicture.asset('assets/icons/duration.svg', height: 18,),
                                        const SizedBox(width: 10,),
                                        Text('20 Minutes', style: setTextStyle(12, FontWeight.w400)),
                                      ],
                                    ),
                                    CircularPercentIndicator(
                                      radius: 18.0,
                                      lineWidth: 4.0,
                                      percent: 0.50,
                                      center: Text("50%", style: setTextStyle(11, FontWeight.w500, appColorGreen),),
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
    );
  }
}
