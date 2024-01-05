import 'package:caprics/dummyData/dummy_data.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_content.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:flutter/material.dart';
import 'package:caprics/widgets/text_style_widgets.dart';

class AddSubtopic extends StatefulWidget {
  const AddSubtopic({super.key});

  @override
  State<AddSubtopic> createState() => _AddSubtopicState();
}

class _AddSubtopicState extends State<AddSubtopic> {
  final schoolData = DummyData.dummySchool;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, 'Add Sub-Topic'),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Container(
                    height: 90,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              offset: const Offset(2, 5),
                              blurRadius: 20,
                              spreadRadius: 1
                          )
                        ]
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(schoolData[0]['image']!),
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(schoolData[0]['name']!, style: setTextStyle(14, FontWeight.w600),softWrap: true, maxLines: 2, overflow: TextOverflow.ellipsis,),
                                  Text('Grade 1 Math', style: setTextStyle(12, FontWeight.w400),),
                                  Text(schoolData[0]['description']!, softWrap: true, maxLines: 2, style: setTextStyle(10, FontWeight.w400), overflow: TextOverflow.ellipsis,)
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 15,),
                  const SizedBox(height: 15,),
                  TextFormField(
                    cursorColor: Colors.black,
                    decoration: textInputDecoration.copyWith(
                        hintText: 'Topic Name',
                        hintStyle: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                    ),
                    style: setTextStyle(16.0, FontWeight.w400),
                    onTap: () {},
                    validator: (val) {
                      return null;
                    },
                  ),
                  const SizedBox(height: 15,),
                  TextFormField(
                    decoration: bottomSheetTextInputDecoration.copyWith(
                      hintText: 'Description',
                      hintStyle: setTextStyle(16, FontWeight.w400, Colors.grey),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                    ),
                    cursorColor: Colors.black,
                    onChanged: (val) {
                      setState((){
                      });
                    },
                    minLines: 5,
                    maxLines: 20,
                    validator: (val) {
                      if(val!.isEmpty) {
                        return 'Teacher\'s instructions are required';
                      }
                      return null;
                    },
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    child: yellowRoundedButton(() {
                      nextScreenReplacement(context, const AddContent());
                    }, 'Save'),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
