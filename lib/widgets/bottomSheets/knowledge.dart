import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

showKnowledgeBottomSheet(context) {
  showModalBottomSheet(
    context: context,
    // isDismissible: false,
    isScrollControlled: true,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) {
        return SizedBox(
          width: double.maxFinite,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: -35,
                right: 15,
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Icon(
                    Icons.close,
                    size: 35,
                    color: Colors.white,
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                    child: Column(
                      children: [
                        Text('View Knowledge', style: setTextStyle(22, FontWeight.w600),),
                        Text(
                          'Lorem Ipsum is simply dummy text of the printing and type setting industry. Lorem Ipsum has been Lorem Ipsum is simply dummy text',
                          style: setTextStyle(13, FontWeight.w400), textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: appColorYellow.withOpacity(0.2),
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text('Category', style: setTextStyle(20, FontWeight.w600), textAlign: TextAlign.center,),
                        ),
                        Expanded(
                          child: Text('Points', style: setTextStyle(20, FontWeight.w600), textAlign: TextAlign.center,),
                        ),
                      ],
                    ),
                  ),
                  for(int i=0; i<4; i++)
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text('Category In', style: setTextStyle(16, FontWeight.w500), textAlign: TextAlign.center,),
                            ),
                            Expanded(
                              child: Text('1 Pts', style: setTextStyle(16, FontWeight.w500), textAlign: TextAlign.center,),
                            ),
                          ],
                        ),
                      ),
                      if(i !=3) const Divider(height: 1,),
                    ],
                  ),
                ],
              )
            ],
          ),
        );
      },
    ),
  );
}