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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, 'Outcome'),
          SliverToBoxAdapter(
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
                  Container(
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
                                // sectionDividerSpace: 0
                                // multiRowsDisplay: false
                              ),
                            ),
                            const Divider(color: Colors.black,),
                            QuillEditor(
                                configurations: QuillEditorConfigurations(
                                    minHeight: MediaQuery.of(context).size.height*0.55,
                                    padding: const EdgeInsets.all(10)
                                ),
                                focusNode: FocusNode(),
                                scrollController: ScrollController()
                            )
                          ],
                        )),
                  ),
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    child: yellowRoundedButton(() {
                      nextScreenPushWithoutAnimation(context, const AddKnowledge());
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
