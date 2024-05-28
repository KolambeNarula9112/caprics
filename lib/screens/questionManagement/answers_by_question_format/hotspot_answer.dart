import 'package:caprics/screens/questionManagement/explanation.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/multiform_step3_widget.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class Hotspot extends StatefulWidget {

  final List tapPoints;
  final Map<String, dynamic> formData;
  const Hotspot({required this.formData, required this.tapPoints, super.key});

  @override
  State<Hotspot> createState() => _HotspotState();
}

class _HotspotState extends State<Hotspot> {

  List pointAnswers = [];
  String selectedValue = 'P1';

  @override
  void initState() {
    super.initState();
    for(int i=0; i< widget.tapPoints.length; i++){
      // pointAnswers.add([TextEditingController(), QuillEditorController(), false]);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Answer'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const MultiformStep3Widget(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          'Points',
                          style: setTextStyle(16, FontWeight.w800)
                      ),
                      for(int i=0; i<widget.tapPoints.length; i++)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                                'P${i+1}',
                                style: setTextStyle(15, FontWeight.w600)
                            ),
                            Row(
                              children: [
                                Radio(
                                    value: 'P${i+1}',
                                    groupValue: selectedValue,
                                    visualDensity: const VisualDensity(horizontal: -4),
                                    onChanged: (value) {
                                      setState(() {
                                        selectedValue = value!;
                                      });
                                    }
                                ),
                                Text('is Correct', style: setTextStyle(12, FontWeight.w500))
                              ],
                            )
                          ],
                        )
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: yellowRoundedButton(() {
                    addResponses();
                  }, 'Next'),
                ),
                const SizedBox(height: 15,),

              ],
            ),
          ),
        ),
      ),

    );
  }

  addResponses() {
    List points = [];
    for(int i=0; i<widget.tapPoints.length; i++) {
      Map<String, dynamic> map = {};
      map.addAll({'x': widget.tapPoints[i][0]});
      map.addAll({'y': widget.tapPoints[i][1]});
      if(selectedValue == 'P${i+1}') {
        map.addAll({'isCorrect': true});
      } else {
        map.addAll({'isCorrect': false});
      }
      points.add(map);
    }
    if(points.isNotEmpty) {
      widget.formData.addAll({'extraDetails': {'points': points}});
    }
    nextScreenPushWithoutAnimation(context, Explanation(formData: widget.formData));
  }
}
