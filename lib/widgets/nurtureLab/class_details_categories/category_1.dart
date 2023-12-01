import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/bottomSheets/assign_to_class.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class Category1 extends StatefulWidget {
  const Category1({super.key});

  @override
  State<Category1> createState() => _Category1State();
}

class _Category1State extends State<Category1> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 8,
      itemExtent: 140,
      itemBuilder: (context, index) {
        return Card(
          surfaceTintColor: Colors.white,
          color: Colors.white,
          elevation: 10,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                flex: 5,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Image.asset('assets/images/course.png', fit: BoxFit.fill,),
                        )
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
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                          child: Text('Grade 1', style: setTextStyle(10, FontWeight.w500),),
                        ),
                      ),
                    ),
                    Positioned(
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
                              height: 25,
                              padding: const EdgeInsets.all(5),
                              child: Image.asset('assets/icons/category1.png', fit: BoxFit.fill,),
                            ),
                            const SizedBox(width: 3,),
                            Text('Category 1', style: setTextStyle(10, FontWeight.w500),),
                            const SizedBox(width: 5,)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                flex: 6,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(child: Text('What are things made of', maxLines: 1, overflow: TextOverflow.ellipsis, style: setTextStyle(15, FontWeight.w600),)),
                              const SizedBox(width: 3,),
                              CircularPercentIndicator(
                                radius: 13.0,
                                lineWidth: 3.0,
                                percent: 0.50,
                                center: Text("50%", style: setTextStyle(9, FontWeight.w500, appColorGreen),),
                                progressColor: appColorGreen,
                                backgroundColor: const Color.fromRGBO(155, 155, 155, 1),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(26),
                                color: const Color.fromRGBO(141, 205, 251, 1)
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            child: Text('Physics', style: setTextStyle(12, FontWeight.w500),),
                          ),
                          const SizedBox(height: 5,),
                          Row(
                            children: [
                              SvgPicture.asset('assets/icons/duration.svg', height: 15, color: Colors.black,),
                              Text(' 20 Minutes', style: setTextStyle(11, FontWeight.w400)),
                              const SizedBox(width: 8,),
                              ImageIcon(const AssetImage('assets/icons/calendarClock.png'), size: 14, color: Colors.black.withOpacity(0.8), ),
                              Text(' Monday - ', style: setTextStyle(11, FontWeight.w400)),
                              Flexible(child: Text(' 2 days ago', style: setTextStyle(11, FontWeight.w400, appColorRed))),

                            ],
                          )
                        ],
                      ),
                      InkWell(
                        onTap: () {
                          showAssignToClassBottomSheet(context);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.black
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          child: Text('Assign', style: setTextStyle(15, FontWeight.w500, Colors.white),),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
