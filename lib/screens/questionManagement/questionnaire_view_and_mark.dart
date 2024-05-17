import 'package:caprics/widgets/app_bar_widgets.dart';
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
    tabController = TabController(length: 6, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Test 2', addHint: true, addHintFunction: addHintFunction),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              TabBar(
                  controller: tabController,

                  tabs: [
                    for(int i=0; i<6; i++)
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        child: Text('${i+1}'),
                      )
                  ]
              )
            ],
          ),
        ),
      ),
    );
  }

  addHintFunction() {

  }
}
