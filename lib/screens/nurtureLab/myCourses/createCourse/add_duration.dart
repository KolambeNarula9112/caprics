import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_outcome.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class AddDuration extends StatefulWidget {
  const AddDuration({super.key});

  @override
  State<AddDuration> createState() => _AddDurationState();
}

class _AddDurationState extends State<AddDuration> {
  String selectedVersion = 'Version',
      selectedSubject = 'Subject',
      selectedAccessibility = 'Accessibility',
      proofTitle = 'Thumbnail';
  List<String> versionList = ['Version', 'Version 1'],
      subjectList = ['Subject'],
      accessibilityList = ['Accessibility'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, 'Duration'),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            children: [
                              Icon(Icons.check_circle, color: appColorYellow,),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black)
                                  ),
                                ),
                              ),
                              Icon(Icons.check_circle, color: appColorYellow,),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey)
                                  ),
                                ),
                              ),
                              const Icon(Icons.radio_button_checked, color: Colors.grey,),
                              Expanded(
                                child: Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(color: Colors.grey)
                                  ),
                                ),
                              ),
                              const Icon(Icons.radio_button_checked, color: Colors.grey,)
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Text('Step 1', style: setTextStyle(14, FontWeight.w400),),
                            const Expanded(child: SizedBox()),
                            Text('Step 2', style: setTextStyle(14, FontWeight.w400),),
                            const Expanded(child: SizedBox()),
                            Text('Step 3', style: setTextStyle(14, FontWeight.w400),),
                            const Expanded(child: SizedBox()),
                            Text('Step 4', style: setTextStyle(14, FontWeight.w400),),
                          ],
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedVersion,
                    buttonStyleData: ButtonStyleData(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.only(right: 10)
                    ),
                    iconStyleData: const IconStyleData(
                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                    hint: Text(
                      '-- select --',
                      style: setTextStyle(
                          12.0, FontWeight.w700, Colors.grey),
                    ),
                    items: versionList.map((subject) {
                      return DropdownMenuItem(
                          value: subject,
                          child: Text(
                            subject,
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedVersion = val as String;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedSubject,
                    buttonStyleData: ButtonStyleData(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.only(right: 10)
                    ),
                    iconStyleData: const IconStyleData(
                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                    hint: Text(
                      '-- select --',
                      style: setTextStyle(
                          12.0, FontWeight.w700, Colors.grey),
                    ),
                    items: subjectList.map((subject) {
                      return DropdownMenuItem(
                          value: subject,
                          child: Text(
                            subject,
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (changedSubject) {
                      setState(() {
                        selectedSubject = changedSubject as String;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedAccessibility,
                    buttonStyleData: ButtonStyleData(
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        padding: const EdgeInsets.only(right: 10)
                    ),
                    iconStyleData: const IconStyleData(
                        icon: Icon(Icons.keyboard_arrow_down_rounded)),
                    hint: Text(
                      '-- select --',
                      style: setTextStyle(
                          12.0, FontWeight.w700, Colors.grey),
                    ),
                    items: accessibilityList.map((course) {
                      return DropdownMenuItem(
                          value: course,
                          child: Text(
                            course,
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedAccessibility = val as String;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  TextFormField(
                    readOnly: true,
                    cursorColor: Colors.black,
                    decoration: textInputDecoration.copyWith(
                        hintText: proofTitle,
                        hintStyle: setTextStyle(16.0, FontWeight.w400),
                        suffixIcon: Image.asset('assets/icons/link.png', color: Colors.black.withOpacity(0.7),),
                        suffixIconConstraints: const BoxConstraints(maxHeight: 18, maxWidth: 45, minHeight: 18, minWidth: 45),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                    ),
                    style: setTextStyle(16.0, FontWeight.w400),
                    onTap: () {

                    },
                    validator: (val) {

                      return null;
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 40, bottom: 10),
                    child: Text(
                      'Preview',
                      style: TextStyle(
                          decoration: TextDecoration.underline,
                          decorationColor: appColorYellow,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: appColorYellow,
                          fontFamily: 'Poppins'
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    child: yellowRoundedButton((){
                      nextScreenPushWithoutAnimation(context, const AddOutcome());
                    }, 'Next'),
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