import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:flutter/material.dart';

class LessonPlanOverview extends StatefulWidget {
  const LessonPlanOverview({super.key});

  @override
  State<LessonPlanOverview> createState() => _LessonPlanOverviewState();
}

class _LessonPlanOverviewState extends State<LessonPlanOverview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            getBackButtonSliverAppBar(context, 'Lesson Plan Overview')
          ],
          body: Column(
            children: [

            ],
          ),
        ),
      ),
    );
  }
}
