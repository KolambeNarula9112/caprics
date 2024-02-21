import 'dart:io';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/createCourseModels/created_course_model.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_outcome.dart';
import 'package:caprics/screens/view_image_in_fullscreen.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_boards.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_versions.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

class AddDuration extends StatefulWidget {
  final Map courseDetails;
  final bool isEdit;
  CreatedCourseModel? createdCourse;
  AddDuration({super.key, required this.courseDetails, required this.isEdit, this.createdCourse});

  @override
  State<AddDuration> createState() => _AddDurationState();
}

class _AddDurationState extends State<AddDuration> {
  late Map courseDetails;
  TextEditingController durationValueController = TextEditingController();
  String? selectedAccessibility, selectedDurationUnit, proofTitle = 'Thumbnail';
  List selectedBoard = [], selectedVersion = [];
  List versionList = [],
      boardList = [],
      accessibilityList = ["School", "Teacher", "Student"],
      durationUnitList =  ["Days", "Hours", "Periods", "Minutes"];
  bool showError = false;
  CreatedCourseModel? createdCourse;
  @override
  void initState() {
    super.initState();
    createdCourse = widget.createdCourse;
    courseDetails = widget.courseDetails;
    getBoards().then((value) {
      boardList =value;
      setState(() {
        if(widget.isEdit) {
          initializeFields();
        }
      });
    });
    getVersions().then((value) {
      versionList = value;
      setState(() {
        if(widget.isEdit) {
          initializeFields();
        }
      });
    });

  }

  fetchDropDownData() async{

  }



  initializeFields() {
    for(var version in versionList) {
      if(version[1] == createdCourse?.versionId) {
        selectedVersion = version;
        break;
      }
    }
    for(var board in boardList) {
      if(board[1] == createdCourse?.boardId) {
        selectedBoard = board;
        break;
      }
    }
    selectedAccessibility = createdCourse?.accessibility?[0];
    durationValueController = TextEditingController(text: createdCourse?.durationValue.toString());
    selectedDurationUnit = createdCourse?.durationUnit;
    proofTitle = createdCourse?.fileName;
  }

  File? image;
  Future pickImage() async {
    try {
      var image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if(image == null) return;
      final imageTemp = File(image.path);
      List? path;
      setState(() {
        this.image = imageTemp;
        path = this.image!.path.split('/');
        proofTitle = path![path!.length-1].toString();
      });
      // debugPrint('image: ${this.image!.path}');
    } on PlatformException catch(e) {
      debugPrint('Failed to pick image: $e');
    }
  }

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
                    value: selectedVersion.isNotEmpty? selectedVersion: null,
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
                      'Version',
                      style: setTextStyle(16, FontWeight.w400, Colors.grey),
                    ),
                    items: versionList.map((version) {
                      return DropdownMenuItem(
                          value: version,
                          child: Text(
                            version[0],
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedVersion = val as List;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedBoard.isNotEmpty? selectedBoard: null,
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
                      'Board',
                      style: setTextStyle(16, FontWeight.w400, Colors.grey),
                    ),
                    items: boardList.map((board) {
                      return DropdownMenuItem(
                          value: board,
                          child: Text(
                            board[0],
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (changedSubject) {
                      setState(() {
                        selectedBoard = changedSubject as List;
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
                      'Accessibility',
                      style: setTextStyle(16, FontWeight.w400, Colors.grey),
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
                    controller: durationValueController,
                    cursorColor: Colors.black,
                    keyboardType: TextInputType.number,
                    decoration: textInputDecoration.copyWith(
                        hintText: 'Duration',
                        hintStyle: setTextStyle(16.0, FontWeight.w400, Colors.grey),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                    ),
                    style: setTextStyle(16.0, FontWeight.w400),
                  ),
                  const SizedBox(height: 15,),
                  DropdownButton2(
                    isExpanded: true,
                    underline: Container(),
                    value: selectedDurationUnit,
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
                      'Duration Unit',
                      style: setTextStyle(16, FontWeight.w400, Colors.grey),
                    ),
                    items: durationUnitList.map((modeOfDelivery) {
                      return DropdownMenuItem(
                          value: modeOfDelivery,
                          child: Text(
                            modeOfDelivery,
                            style: setTextStyle(16.0, FontWeight.w400),
                          ));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedDurationUnit = val as String;
                      });
                    },
                  ),
                  const SizedBox(height: 15,),
                  TextFormField(
                    readOnly: true,
                    cursorColor: Colors.black,
                    decoration: textInputDecoration.copyWith(
                        hintText: proofTitle,
                        hintStyle: setTextStyle(16.0, FontWeight.w400, proofTitle == 'Thumbnail'? Colors.grey: Colors.black),
                        suffixIcon: Image.asset('assets/icons/link.png', color: Colors.grey),
                        suffixIconConstraints: const BoxConstraints(maxHeight: 18, maxWidth: 45, minHeight: 18, minWidth: 45),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                    ),
                    style: setTextStyle(16.0, FontWeight.w400),
                    onTap: () {
                      pickImage();
                    },
                    validator: (val) {
                      if (proofTitle ==
                          'Thumbnail') {
                        return 'select a proof';
                      }
                      return null;
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 40, bottom: 10),
                    child: GestureDetector(
                      onTap: () {
                        if(image == null && proofTitle == 'Thumbnail') {
                          showSnackbar(context, 'Please select a thumbnail!');
                        } else if(widget.isEdit && image == null){
                          nextScreen(context, ViewImageInFullScreen(filePath: createdCourse!.fileName!, source: 'network'));
                        } else {
                          nextScreen(context, ViewImageInFullScreen(filePath: image!.path, source: 'local'));
                        }
                      },
                      child: Text(
                        'Preview',
                        style: setTextStyle(18, FontWeight.w500, appColorYellow).copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: appColorYellow,
                        )
                      ),
                    ),
                  ),
                  Visibility(
                      visible: showError,
                      child: Text(
                        'One or more fields are missing!',
                        style: setTextStyle(12, FontWeight.normal, const Color.fromRGBO(240, 41, 41, 1)),
                      ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    child: yellowRoundedButton((){
                      if(
                      selectedVersion.isEmpty || selectedBoard.isEmpty || selectedAccessibility == null ||
                      durationValueController.text.isEmpty || selectedDurationUnit == null || proofTitle == 'Thumbnail' || (image == null && createdCourse == null)
                      ) {
                        showError = true;
                        setState(() {});
                      } else {
                        showError = false;
                        setState(() {});
                        courseDetails['versionId'] = selectedVersion[1];
                        courseDetails['boardId'] = selectedBoard[1];
                        courseDetails['accessibility'] = selectedAccessibility;
                        courseDetails['durationValue'] = durationValueController.text;
                        courseDetails['durationUnit'] = selectedDurationUnit;
                        if(image != null) {
                          courseDetails['thumbnail'] = image;
                        }
                        nextScreenPushWithoutAnimation(context, AddOutcome(courseDetails: courseDetails, isEdit: widget.isEdit, createdCourse: createdCourse));
                      }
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