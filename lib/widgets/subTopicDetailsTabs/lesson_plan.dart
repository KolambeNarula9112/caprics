import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/bottomSheets/skip_reason.dart';
import 'package:caprics/widgets/subTopicDetailsTabs/lesson_plan_data.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class LessonPlan extends StatefulWidget {
  const LessonPlan({super.key});

  @override
  State<LessonPlan> createState() => _LessonPlanState();
}

class _LessonPlanState extends State<LessonPlan> {

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20,),
          LessonPlanData(title: 'Domain Name', icon: 'assets/icons/web.png', color: appColorGreen,),
          const SizedBox(height: 20,),
          LessonPlanData(title: 'Domain Name', icon: 'assets/icons/web.png', color: appColorGreen,),
          const SizedBox(height: 20,),
          LessonPlanData(title: 'Paragraph', icon: 'assets/icons/web.png', color: appColorLightBlue,),
          const SizedBox(height: 20,),
          LessonPlanData(title: 'Paragraph Name', icon: 'assets/icons/web.png', color: appColorRed, image: true,),
          const SizedBox(height: 20,),
          LessonPlanData(title: 'Code', icon: 'assets/icons/code.png', color: appColorViolet, code: true,),
          const SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      surfaceTintColor: Colors.white,
                      side: BorderSide(color: appColorYellow),
                      minimumSize: Size((MediaQuery.of(context).size.width-55)/2, 50)
                  ),
                  onPressed: () {
                    showSkipReasonBottomSheet(context);
                  },
                  child: Text('Skip', style: setTextStyle(18, FontWeight.w600, appColorYellow),),
                ),
              ),
              const SizedBox(width: 15,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: appColorYellow,
                    minimumSize: Size((MediaQuery.of(context).size.width-55)/2, 50)
                ),
                onPressed: () {

                },
                child: Text('Mark as complete ', style: setTextStyle(18, FontWeight.w600),),
              ),
            ],
          ),
          const SizedBox(height: 30,),
        ],
      ),
    );
  }
}
