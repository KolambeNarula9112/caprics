import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_knowledge.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';

class AddOutcome extends StatefulWidget {
  const AddOutcome({super.key});

  @override
  State<AddOutcome> createState() => _AddOutcomeState();
}

class _AddOutcomeState extends State<AddOutcome> {
  final QuillController quillController = QuillController.basic();
  bool showError = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Outcome'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: appColorYellow,
                          ),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black)),
                            ),
                          ),
                          Icon(
                            Icons.check_circle,
                            color: appColorYellow,
                          ),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color: Colors.black)),
                            ),
                          ),
                          Icon(
                            Icons.check_circle,
                            color: appColorYellow,
                          ),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey)),
                            ),
                          ),
                          const Icon(
                            Icons.radio_button_checked,
                            color: Colors.grey,
                          )
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'Step 1',
                          style: setTextStyle(14, FontWeight.w400),
                        ),
                        const Expanded(child: SizedBox()),
                        Text(
                          'Step 2',
                          style: setTextStyle(14, FontWeight.w400),
                        ),
                        const Expanded(child: SizedBox()),
                        Text(
                          'Step 3',
                          style: setTextStyle(14, FontWeight.w400),
                        ),
                        const Expanded(child: SizedBox()),
                        Text(
                          'Step 4',
                          style: setTextStyle(14, FontWeight.w400),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 15),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(10)
                  ),
                  child: QuillProvider(
                      configurations: QuillConfigurations(controller: quillController),
                      child: Column(
                        children: [
                          const QuillToolbar(
                            configurations: QuillToolbarConfigurations(
                              toolbarIconAlignment: WrapAlignment.start,
                              toolbarIconCrossAlignment: WrapCrossAlignment.start,
                              toolbarSectionSpacing: 0,
                            ),
                          ),
                          const Divider(color: Colors.black,),
                            Expanded(
                              child: QuillEditor(
                                configurations: const QuillEditorConfigurations(
                                    scrollable: true,
                                    padding: EdgeInsets.all(10),
                                ),
                                focusNode: FocusNode(),
                                scrollController: ScrollController()
                          ),
                            )
                        ],
                      )),
                ),
              ),
              const SizedBox(height: 15),
              Visibility(
                visible: showError,
                child: Text(
                  'Outcome is required!',
                  style: setTextStyle(12, FontWeight.normal, const Color.fromRGBO(240, 41, 41, 1)),
                ),
              ),
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                child: yellowRoundedButton(() {
                  // debugPrint('//// \n ${quillController.document.toDelta()}');
                  if(!quillController.document.isEmpty()) {
                    showError = false;
                    setState(() {});
                    nextScreenPushWithoutAnimation(context, const AddKnowledge());
                  } else {
                    showError = true;
                    setState(() {});
                  }
                }, 'Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
