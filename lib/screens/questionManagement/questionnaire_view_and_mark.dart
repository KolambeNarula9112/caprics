import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:caprics/widgets/viewQuestion/question_view.dart';
import 'package:flutter/material.dart';

class QuestionnaireViewAndMark extends StatefulWidget {
  const QuestionnaireViewAndMark({super.key});

  @override
  State<QuestionnaireViewAndMark> createState() => _QuestionnaireViewAndMarkState();
}

class _QuestionnaireViewAndMarkState extends State<QuestionnaireViewAndMark> with SingleTickerProviderStateMixin {

  late final TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 16, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Test 2', addHint: true, addHintFunction: addHintFunction),
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
          ],
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TabBar(
                    tabAlignment: TabAlignment.center,
                    controller: tabController,
                    isScrollable: true,
                    splashFactory: NoSplash.splashFactory,
                    dividerColor: Colors.transparent,
                    indicatorColor: Colors.transparent,
                    indicatorWeight: 0.1,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    labelPadding: const EdgeInsets.symmetric(horizontal: 5),
                    labelColor: Colors.black,
                    labelStyle: setTextStyle(12, FontWeight.w600),
                    unselectedLabelStyle: setTextStyle(12, FontWeight.w400),
                    indicatorSize: TabBarIndicatorSize.label,
                    indicatorPadding: EdgeInsets.zero,
                    indicator: BoxDecoration(
                        color: appColorYellow,
                        shape: BoxShape.circle,
                        // borderRadius: BorderRadius.circular(100)
                    ),
                    onTap: (index) {
                      setState(() {});
                    },
                    tabs: [
                      for(int i=0; i<16; i++)
                        Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: appColorYellow)
                            ),
                            padding: const EdgeInsets.all(20),
                            child: Text('${i+1}')
                        )
                    ]

                ),
                Flexible(child: QuestionView(questionNo: tabController.index))
              ],
            ),
          ),
        ),
      ),
    );
  }

  addHintFunction() {

  }
}
