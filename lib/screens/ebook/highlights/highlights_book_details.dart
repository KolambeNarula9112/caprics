import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class HighLightDetails extends StatefulWidget {
  final String title;
  const HighLightDetails({super.key,required this.title});

  @override
  State<HighLightDetails> createState() => _HighLightDetailsState();
}

class _HighLightDetailsState extends State<HighLightDetails> {
  List continueReading = [
    {
      'tittle': "Lorem ipsum dolor sit vitae justo in nec egestas et justo. Cras rutrum ut kjkum ut......",
      'topicName': "Rhymes Book-B",
      'pageNo': "Page 2",
    },
    {
      'tittle': "Lorem ipsum dolor sit vitae justo in nec egestas et justo. Cras rutrum ut rutrum ut......",
      'topicName': "Rhymes Book-B",
      'pageNo': "Page 4",
    },
    {
      'tittle': "Lorem ipsum dolor sit vitae justo in nec egestas et justo. Cras rutrum ut rutrkjkjkjkjkjkjkum ut......",
      'topicName': "Rhymes Book-B",
      'pageNo': "Page 2",
    },
    {
      'tittle': "Lorem ipsum dolor sit vitae justo in nec egestas et justo. Cras rutrum ut rutrum ut......",
      'topicName': "Rhymes Book-B",
      'pageNo': "Page 4",
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, widget.title, back: true,),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            child: Column(
              children: [
                vGap(10),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: continueReading.length,
                 // itemExtent: 10,
                  itemBuilder: (context, index) {
                    final contentItem = continueReading[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Column(
                        children: [
                          Text(contentItem['tittle'],style: setTextStyle(16, FontWeight.w400),maxLines: 2,overflow: TextOverflow.ellipsis,),
                          vGap(10),
                          Row(
                            children: [
                              Container(
                                height: 12,
                                width: 12,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: appColorYellow
                                ),
                              ),
                              hGap(5),
                              Text('Topic Name',style: setTextStyle(10, FontWeight.w600),),
                              hGap(5),
                              Text(contentItem['topicName'],style: setTextStyle(10, FontWeight.w400),),
                              const Spacer(),
                              Text(contentItem['pageNo'],style: setTextStyle(10, FontWeight.w400),),
                            ],
                          )
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),

    );
  }
}