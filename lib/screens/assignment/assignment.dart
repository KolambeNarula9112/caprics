import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/nurtureLab/assign_to_class.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class Assignment extends StatefulWidget {
  const Assignment({super.key});

  @override
  State<Assignment> createState() => _AssignmentState();
}

class _AssignmentState extends State<Assignment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'A Happy Child', addHint: true, addHintFunction: (){}),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                          width: double.maxFinite,
                          child: Image.asset('assets/images/media1.png', fit: BoxFit.cover)),
                    ),
                    Positioned(
                      top: 10,
                        left: 10,
                        child: Container(
                          decoration: BoxDecoration(
                            color: appColorBabyPinkDark,
                            borderRadius: BorderRadius.circular(15)
                          ),
                          padding: const EdgeInsets.all(5),
                          child: Text('Mandate', style: setTextStyle(10, FontWeight.w500)),
                        )
                    )
                  ],
                ),
                vGap(10),
                Text(
                  'My house is red - a little house; A happy child am I. I laugh and play the whole day long, I hardly ever cry',
                  style: setTextStyle(12, FontWeight.w400),
                ),
                vGap(20),
                Container(
                  // height: 90,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(.30),
                        spreadRadius: 5,
                        blurRadius: 7,
                        offset: const Offset(0, 0),
                      )
                    ],
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),

                  padding: EdgeInsets.all(10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          SizedBox(
                              height: 45,
                              // width: 30,
                              child: Image.asset('assets/images/media1.png')
                          ),
                          Text('Homework', style: setTextStyle(10, FontWeight.w500), maxLines: 1, overflow: TextOverflow.ellipsis,)
                        ],
                      ),
                      Column(
                        children: [
                          SizedBox(
                              height: 45,
                              // width: 30,
                              child: Image.asset('assets/images/media1.png')
                          ),
                          Text('Homework', style: setTextStyle(10, FontWeight.w500))
                        ],
                      ),
                      Column(
                        children: [
                          SizedBox(
                              height: 45,
                              // width: 30,
                              child: Image.asset('assets/images/media1.png')
                          ),
                          Text('Homework', style: setTextStyle(10, FontWeight.w500))
                        ],
                      ),
                      Column(
                        children: [
                          SizedBox(
                              height: 45,
                              // width: 30,
                              child: Image.asset('assets/images/media1.png')
                          ),
                          Text('Homework', style: setTextStyle(10, FontWeight.w500))
                        ],
                      )
                    ],
                  )
                ),
                vGap(30),
                Text('Instructions', style: setTextStyle(17, FontWeight.w600)),
                vGap(5),
                Text(
                  'Lorem ipsum dolor sit amet consectetur. Sed amet eget tortor gravida massa fringilla at donec amet.',
                  style: setTextStyle(12, FontWeight.w400),
                ),
                vGap(15),
                Text('Badges', style: setTextStyle(17, FontWeight.w600)),
                vGap(5),
                Wrap(
                  spacing: 5,
                  runSpacing: 10,
                  children: [
                    for(int i=0; i<8; i++)
                      CircleAvatar(
                        radius: 30,
                        foregroundImage: AssetImage('assets/images/media1.png'),
                      ),
                  ],
                ),
                vGap(60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 11,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all()
                        ),
                        padding: const EdgeInsets.all(10),
                        alignment: Alignment.center,
                        child: Text('View Contents', style: setTextStyle(17, FontWeight.w500)),
                      ),
                    ),
                    const Expanded(
                        flex: 1,
                        child: SizedBox()
                    ),
                    Expanded(
                      flex: 11,
                      child: GestureDetector(
                        onTap: () {
                          showAssignToClassBottomSheet(context, "gradeId", "courseId", "courseName", "bundleId");
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(),
                              color: appColorYellow
                          ),
                          padding: const EdgeInsets.all(10),
                          alignment: Alignment.center,
                          child: Text('Assign', style: setTextStyle(17, FontWeight.w600)),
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
    );
  }
}
