import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/viewPlanner/daily_planner.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';

class ViewPlanner extends StatefulWidget {
  final List<CourseModel> courses;
  const ViewPlanner({
    super.key,
    required this.courses,
  });

  @override
  State<ViewPlanner> createState() => _ViewPlannerState();
}

class _ViewPlannerState extends State<ViewPlanner> with SingleTickerProviderStateMixin {
  // page slider
  List classSlides = [
    {
      'name': 'Jacob Jones',
      'number': '123456789',
      'country': 'India',
      'start': '12-Jan-2024 - ',
      'end': '18-jan-2025',
      'identity': 'aadhar Card',
    },
    {
      'name': 'Deep',
      'number': '123456789',
      'country': 'India',
      'start': '12-Jan-2024 - ',
      'end': '18-jan-2025',
      'identity': 'Pan Card',
    },
    {
      'name': 'Jacob Jones',
      'number': '123456789',
      'country': 'India',
      'start': '12-Jan-2024 - ',
      'end': '18-jan-2025',
      'identity': 'aadhar Card',
    },
  ];
  int currentIndex = 0;

  List expendableList = [
    {
      'titleImage': 'assets/images/media1.png',
      'title': "Maths",
    },
    {
      'titleImage': 'assets/images/media2.png',
      'title': "English",
    },
    {
      'titleImage': 'assets/images/media1.png',
      'title': "Maths",
    },
    {
      'titleImage': 'assets/images/media1.png',
      'title': "Maths",
    },
  ];

  List expendableChildList = [
    {
      'title': "Identification of uppercase and lowercase and letter of  Aa Bb Cc",
    },
    {
      'title': "Identification of uppercase and lowercase and letter of  Aa Bb Cc",
    },
    {
      'title': "Identification of uppercase and lowercase and letter of  Aa Bb Cc",
    },
  ];

  List<ExpandableController> expandableControllerList = [];

  // late AnimationController _controller;
  // late Animation<Offset> slideAnimation;



  // dropdown
  List<String>? selectedGrade, selectedSubject, selectedClass;
  List<String> uniqueGradeIds = [], uniqueSubjectIds = [], classNameId=[];
  late List<GradeModel> grades;
  List<List<String>> gradeList = [], subjectList = [], courseNameList=[];
  bool gradesFetched =false, subjectsFetched = false;

  //slider
  final double _currentSliderValue = 50;
  double animationsHeight = 0;
  bool isVisible = false;

  List<CourseModel>? coursesModel;
  int selectedIndex = 0;
  final CarouselController _carouselController = CarouselController();

  @override
  void initState() {
    super.initState();
  //  isVisible = false;
  //   _controller = AnimationController(vsync: this,duration: const Duration(milliseconds: 1000));
  //   slideAnimation = Tween(begin: const Offset(0,-2),end: Offset.zero).animate(_controller);

    coursesModel = widget.courses;

    if(coursesModel !=null){
      for(int i=0; i< coursesModel!.length; i++){
        if(!classNameId.contains(coursesModel?[i].courseCategoryId)){
          courseNameList.add([coursesModel?[i].name ?? '', coursesModel?[i].id ?? '']);
          classNameId.add(coursesModel![i].id);
        }
      }
    }

    for (int i = 0; i < expendableList.length; i++) {
      expandableControllerList.add(ExpandableController());
    }
    getGrades().then((value) {
      grades = value;
      gradesFetched = true;
      for(var grade in grades) {
        if(!uniqueGradeIds.contains(grade.gradeId)) {
          gradeList.add([grade.gradeName, grade.gradeId]);
          uniqueGradeIds.add(grade.gradeId);
        }

        for(var subject in grade.sections) {
          if(subject.subject != null) {
            if(!uniqueSubjectIds.contains(subject.subject?.subjectId)){
              subjectList.add([subject.subject!.name, subject.subject!.subjectId]);
              uniqueSubjectIds.add(subject.subject!.subjectId);
            }
          }
        }
        selectedGrade = (gradeList.isNotEmpty)? gradeList[0] : selectedGrade;
        selectedClass = (courseNameList.isNotEmpty)? courseNameList[0] : selectedClass;
        // for(var subject in grade.sections) {
        //   if(subject.subject != null) {
        //     if(!uniqueSubjectIds.contains(subject.subject?.subjectId)){
        //       subjectList.add([subject.subject!.name, subject.subject!.subjectId]);
        //       uniqueSubjectIds.add(subject.subject!.subjectId);
        //     }
        //   }
        // }
      }
      if(mounted) {
        setState(() {}
        );
      }
     // debugPrint('in grade@@: ${uniqueGradeIds.length} // $value');
    });

   // getGradeName();
  }

  getGradeName(gradeId) {
    for(var grade in grades) {
      if(grade.gradeId.toString() == gradeId) {
        return grade.gradeName;
      }
    }
    return 'Grade-Name';
  }

  @override
  Widget build(BuildContext context) {
   var height  =  MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'View Planner',
          back: true,
          filter: true, filterFunction: filterFunction,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 5),
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                height: animationsHeight,
                child: Row(
                  children: [
                    Expanded(
                      flex: 12,
                      child: DropdownButton2(
                        isExpanded: true,
                        underline: Container(),
                        value: selectedGrade,
                        buttonStyleData: ButtonStyleData(
                            decoration: BoxDecoration(
                              border: Border.all(color: appColorYellow, width: 1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.only(right: 10, top: 5, bottom: 5)
                        ),
                        iconStyleData: const IconStyleData(
                            icon: Icon(Icons.keyboard_arrow_down_rounded)),
                        dropdownStyleData: DropdownStyleData(
                            maxHeight: 200,
                            scrollbarTheme: ScrollbarThemeData(
                                thumbColor: MaterialStateProperty.all<Color>(appColorYellow)
                            )
                        ),
                        menuItemStyleData: const MenuItemStyleData(height: 40),
                        hint: Text('-- select --', style: setTextStyle(12.0, FontWeight.w700, Colors.grey),),
                        items: gradeList.map((grade) {
                          return DropdownMenuItem(
                              value: grade,
                              child: Text(
                                grade[0],
                                style: setTextStyle(14.0, FontWeight.w400),
                              ));
                        }).toList(),
                        onChanged: (changedGrade) {
                          setState(() {
                            selectedGrade = changedGrade as List<String>;
                          });
                          // filterCourses();
                        },
                      ),
                    ),
                    const Expanded(flex: 1, child: SizedBox()),
                    Expanded(
                      flex: 12,
                      child: DropdownButton2(
                        isExpanded: true,
                        underline: Container(),
                        value: selectedClass,
                        buttonStyleData: ButtonStyleData(
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: appColorYellow,
                                  width: 1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.only(right: 10, top: 5, bottom: 5)
                        ),
                        iconStyleData: const IconStyleData(
                            icon: Icon(Icons.keyboard_arrow_down_rounded)),
                        dropdownStyleData: DropdownStyleData(
                            maxHeight: 200,
                            scrollbarTheme: ScrollbarThemeData(
                                thumbColor: MaterialStateProperty.all<Color>(appColorYellow)
                            )
                        ),
                        menuItemStyleData: const MenuItemStyleData(
                            height: 40
                        ),
                        hint: Text(
                          '-- select --',
                          style: setTextStyle(12.0, FontWeight.w700, Colors.grey),
                        ),
                        items: courseNameList.map((subject) {
                          return DropdownMenuItem(
                              value: subject,
                              child: Text(
                                subject[0],
                                style: setTextStyle(14.0, FontWeight.w400),
                              ));
                        }).toList(),
                        onChanged: (changedSubject) {
                          setState(() {
                            selectedClass = changedSubject as List<String>;
                            selectedIndex = courseNameList.indexOf(changedSubject);
                          });
                          _carouselController.animateToPage(selectedIndex);

                          // filterCourses();
                        },
                      ),
                    )
                  ],
                ),

              ),

              // isVisible
              //     ? Container()
              //     : SlideTransition(
              //   position: slideAnimation,
              //   child: ,
              // ),

              CarouselSlider.builder(
                  itemCount: coursesModel?.length,
                  carouselController: _carouselController,
                  itemBuilder: (context,index, currentIndex){
                    final courseItem = coursesModel?[index];
                    return Padding(
                      padding: const EdgeInsets.only(left: 2,right: 2,top: 10,bottom: 10),
                      child: Container(
                        width: double.infinity,
                      //  height: MediaQuery.of(context).size.height*.80,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(.30),
                              spreadRadius: 5,
                              blurRadius: 7,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height*.15,
                                    width: double.infinity,
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.only(topRight: Radius.circular(10),topLeft: Radius.circular(10)),
                                      child: Image.network(Constants.capricsUploadsAPI + (courseItem!.fileName), fit: BoxFit.cover,),
                                    ),
                                  ),
                                  SizedBox(
                                      height: MediaQuery.of(context).size.height*.15,
                                      width: double.infinity,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: appColorBlack.withOpacity(.40),
                                          borderRadius: const BorderRadius.only(topRight: Radius.circular(10),topLeft: Radius.circular(10)),
                                        ),
                                      )
                                  ),
                                  if(gradesFetched)
                                     Positioned(
                                    top: 10,
                                    left: 10,
                                    child: Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(40),
                                          color: appColorYellow
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        child: Text(
                                          getGradeName(courseItem.gradeId.id),
                                          //  getGradeName('grade'),
                                          style: setTextStyle(10, FontWeight.w500),
                                        ),
                                      ),
                                    ),
                                  ) ,
                                  Positioned(
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                          child: Text(
                                            courseItem.name,
                                            style: setTextStyle(14, FontWeight.w600,Colors.white),
                                          ),
                                        ),
                                        Align(
                                          alignment: Alignment.topCenter,
                                          child: Text('${(_currentSliderValue).toStringAsFixed(0)} %',
                                            style: setTextStyle(12, FontWeight.w500,Colors.white),
                                          ),),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 5),
                                          child: ClipRRect(
                                            borderRadius: const BorderRadius.all(Radius.circular(10)),
                                            child: LinearProgressIndicator(
                                              semanticsLabel: _currentSliderValue.toString() ,
                                              value: _currentSliderValue/100,
                                              minHeight: 6,
                                              valueColor: AlwaysStoppedAnimation<Color>(appColorGreen),
                                              backgroundColor: Colors.white,
                                            ),
                                          ),
                                        ),
                                        // SizedBox(
                                        //   height: 20,
                                        // )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 5,bottom: 10,right: 14),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          GestureDetector(
                                            onTap: (){},
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: appColorBlack
                                                ),
                                                child: const Padding(
                                                  padding: EdgeInsets.all(3),
                                                  child: Icon(Icons.close, color: (Colors.white), size: 10,),
                                                )),
                                          ),
                                          const SizedBox(width: 10,),
                                          GestureDetector(
                                            onTap: (){},
                                            child: const Icon(Icons.check_circle, color: (Colors.green), size: 18,),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text('Lorem ipsum dolor sit amet consectetur. Vel et dui id orci '
                                        'vehicula donec vehicula placerat tortor.Lorem Lorem ipsum dolor sit amet consectetur. Vel et dui id orci ',
                                      softWrap: true,
                                      maxLines: 2,
                                      style: setTextStyle(11, FontWeight.w400,appColorBlack.withOpacity(.50)),),
                                    ListView.builder(
                                      itemCount: expendableList.length,
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, index) {
                                        final  expendableItem = expendableList[index];
                                        return Padding(
                                          padding: const EdgeInsets.only(top: 10, bottom: 10, left: 0, right: 0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(10),
                                                color: appColorSeaBlueLight.withOpacity(.78),
                                                boxShadow: [
                                                  BoxShadow(
                                                      color: Colors.grey.withOpacity(0.5),
                                                      offset: const Offset(0, 1),
                                                      blurRadius: 4,
                                                      spreadRadius: 0.5)
                                                ]
                                            ),
                                            child: ExpandablePanel(
                                                controller: expandableControllerList[index]..addListener(() {
                                                  setState(() {});
                                                }),
                                                theme: const ExpandableThemeData(
                                                    hasIcon: false,
                                                    useInkWell: false,
                                                    animationDuration: Duration(milliseconds: 200)),
                                                header: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius: expandableControllerList[index].expanded
                                                        ? const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))
                                                        : BorderRadius.circular(10),
                                                    color: appColorSeaBlueLight,
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(top: 5,bottom: 5,right: 10,left: 10),
                                                    child: Row(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Flexible(
                                                          child: Row(
                                                            crossAxisAlignment: CrossAxisAlignment.center,
                                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                            children: [
                                                              Flexible(
                                                                child: Row(
                                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                                  children: [
                                                                    SizedBox(
                                                                      width:  50,
                                                                      height: 45,
                                                                      child: ClipRRect(
                                                                          borderRadius: BorderRadius.circular(8),
                                                                          child: Image.asset(expendableItem['titleImage'],fit: BoxFit.cover,)
                                                                      ),
                                                                    ),
                                                                    const SizedBox(width: 15,),
                                                                    Text(
                                                                      expendableItem['title'],
                                                                      style: setTextStyle(14, FontWeight.w600),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              GestureDetector(
                                                                onTap: (){
                                                                },
                                                                child: const Icon(
                                                                  Icons.check_circle,
                                                                  color: (Colors.green),
                                                                  size: 18,
                                                                ),
                                                              ),
                                                              const SizedBox(width: 8),
                                                              expandableControllerList[index].expanded
                                                                  ? const Icon(Icons.keyboard_arrow_up_rounded,)
                                                                  : const Icon(Icons.keyboard_arrow_down_rounded,),
                                                            ],
                                                          ),
                                                        ),
                                                        // Row(
                                                        //   children: [
                                                        //     const Icon(
                                                        //       Icons.access_time_rounded,
                                                        //       size: 18,
                                                        //     ),
                                                        //     const SizedBox(width: 5),
                                                        //     Text(
                                                        //       '${filteredCourseDetailsList[index].durationValue} ${filteredCourseDetailsList[index].durationUnit.toString().toLowerCase()}',
                                                        //       style: setTextStyle(
                                                        //           14, FontWeight.w400),
                                                        //     ),
                                                        //   ],
                                                        // )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                collapsed: Container(),
                                                expanded: Padding(
                                                  padding: const EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                                                  child: ListView.builder(
                                                    itemCount: expendableChildList.length,
                                                    shrinkWrap: true,
                                                    physics: const NeverScrollableScrollPhysics(),
                                                    itemBuilder: (context, index) {
                                                      // final  expendableItem = expendableList[index];
                                                      return Padding(
                                                        padding: const EdgeInsets.only(top:5,bottom: 5),
                                                        child: Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                          children: [
                                                            Flexible(
                                                              child: Text(
                                                                'Identification of uppercase and lowercase and letter of Aa Bb Cc Identification of uppercase and lowercase and letter of Aa Bb Cc ',
                                                                style: setTextStyle(10, FontWeight.w500,),
                                                                maxLines: 1,
                                                                overflow: TextOverflow.ellipsis,
                                                              ),
                                                            ),
                                                            const SizedBox(width: 10,),
                                                            GestureDetector(
                                                              onTap: (){
                                                              },
                                                              child: const Icon(
                                                                Icons.check_circle,
                                                                color: (Colors.green),
                                                                size: 18,
                                                              ),
                                                            ),

                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  ),



                                                )
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                    //     Padding(
                                    //       padding: const EdgeInsets.only(top: 10, bottom: 10, left: 0, right: 0),
                                    //       child: ExpandablePanel(
                                    //           // controller: expandableControllerList[index]..addListener(() {
                                    //           //   setState(() {});
                                    //           // }),
                                    //           controller: expandableControllerList..addListener(() {
                                    //             setState(() {});
                                    //           }),
                                    //           theme: const ExpandableThemeData(
                                    //               hasIcon: false,
                                    //               useInkWell: false,
                                    //               animationDuration:
                                    //               Duration(milliseconds: 200)),
                                    //           header: Container(
                                    //             // decoration: BoxDecoration(
                                    //             //   borderRadius: expandableControllerList.expanded
                                    //             //       ? const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))
                                    //             //       : BorderRadius.circular(10),
                                    //             //   color: appColorCream,
                                    //             // ),
                                    //             child: Padding(
                                    //               padding: const EdgeInsets.only(top: 5,bottom: 5,right: 10),
                                    //               child: Row(
                                    //                 crossAxisAlignment: CrossAxisAlignment.start,
                                    //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //                 children: [
                                    //                   Flexible(
                                    //                     child: Row(
                                    //                       crossAxisAlignment: CrossAxisAlignment.center,
                                    //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //                       children: [
                                    //                         Flexible(
                                    //                           child: Row(
                                    //                             crossAxisAlignment: CrossAxisAlignment.center,
                                    //                             children: [
                                    //                               SizedBox(
                                    //                                 width:  50,
                                    //                                 height: 50,
                                    //                                 child: ClipRRect(
                                    //                                     borderRadius: BorderRadius.circular(8),
                                    //                                     child: Image.asset('assets/images/media1.png',fit: BoxFit.cover,)
                                    //                                 ),
                                    //                               ),
                                    //                               const SizedBox(width: 15,),
                                    //                               Text(
                                    //                                 'English',
                                    //                                 style: setTextStyle(14, FontWeight.w600),
                                    //                               ),
                                    //                             ],
                                    //                           ),
                                    //                         ),
                                    //                         const SizedBox(width: 8),
                                    //                         expandableControllerList.expanded ?
                                    //                         const Icon(
                                    //                           Icons.keyboard_arrow_up_rounded,
                                    //                         ):
                                    //                         const Icon(
                                    //                           Icons.keyboard_arrow_down_rounded,
                                    //                         ),
                                    //
                                    //
                                    //                       ],
                                    //                     ),
                                    //                   ),
                                    //                   // Row(
                                    //                   //   children: [
                                    //                   //     const Icon(
                                    //                   //       Icons.access_time_rounded,
                                    //                   //       size: 18,
                                    //                   //     ),
                                    //                   //     const SizedBox(width: 5),
                                    //                   //     Text(
                                    //                   //       '${filteredCourseDetailsList[index].durationValue} ${filteredCourseDetailsList[index].durationUnit.toString().toLowerCase()}',
                                    //                   //       style: setTextStyle(
                                    //                   //           14, FontWeight.w400),
                                    //                   //     ),
                                    //                   //   ],
                                    //                   // )
                                    //                 ],
                                    //               ),
                                    //             ),
                                    //           ),
                                    //           collapsed: Container(),
                                    //           expanded: Padding(
                                    //             padding: const EdgeInsets.symmetric(vertical: 5,),
                                    //             child: Column(
                                    //               children: [
                                    //                 Container(
                                    //                   decoration: BoxDecoration(
                                    //                     borderRadius: BorderRadius.circular(5),
                                    //                     color: appColorSeaBlueLight,
                                    //                   ),
                                    //                   child: Padding(
                                    //                     padding: const EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                                    //                     child: Row(
                                    //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //                       children: [
                                    //                         Flexible(
                                    //                           child: Text(
                                    //                             'Identification of uppercase and lowercase and letter of Aa Bb Cc Identification of uppercase and lowercase and letter of Aa Bb Cc ',
                                    //                             style: setTextStyle(10, FontWeight.w500,),
                                    //                             maxLines: 3,
                                    //                             overflow: TextOverflow.ellipsis,
                                    //                           ),
                                    //                         ),
                                    //                         const SizedBox(width: 10,),
                                    //                         GestureDetector(
                                    //                           onTap: (){
                                    //                           },
                                    //                           child: const Icon(
                                    //                                 Icons.check_circle,
                                    //                                 color: (Colors.green),
                                    //                                 size: 18,
                                    //                               ),
                                    //                         ),
                                    //
                                    //                       ],
                                    //                     ),
                                    //                   ),
                                    //                 ),
                                    //               ],
                                    //             ),
                                    //           )
                                    //       ),
                                    // ),
                                    //     Padding(
                                    //     padding: const EdgeInsets.only(top: 10, bottom: 10, left: 0, right: 0),
                                    //     child: ExpandablePanel(
                                    //         // controller: expandableControllerList[index]..addListener(() {
                                    //         //   setState(() {});
                                    //         // }),
                                    //         controller: expandableControllerList..addListener(() {
                                    //           setState(() {});
                                    //         }),
                                    //         theme: const ExpandableThemeData(
                                    //             hasIcon: false,
                                    //             useInkWell: false,
                                    //             animationDuration:
                                    //             Duration(milliseconds: 200)),
                                    //         header: Container(
                                    //           // decoration: BoxDecoration(
                                    //           //   borderRadius: expandableControllerList.expanded
                                    //           //       ? const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))
                                    //           //       : BorderRadius.circular(10),
                                    //           //   color: appColorCream,
                                    //           // ),
                                    //           child: Padding(
                                    //             padding: const EdgeInsets.only(top: 5,bottom: 5,right: 10),
                                    //             child: Row(
                                    //               crossAxisAlignment: CrossAxisAlignment.start,
                                    //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //               children: [
                                    //                 Flexible(
                                    //                   child: Row(
                                    //                     crossAxisAlignment: CrossAxisAlignment.center,
                                    //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //                     children: [
                                    //                       Flexible(
                                    //                         child: Row(
                                    //                           crossAxisAlignment: CrossAxisAlignment.center,
                                    //                           children: [
                                    //                             SizedBox(
                                    //                               width:  50,
                                    //                               height: 50,
                                    //                               child: ClipRRect(
                                    //                                   borderRadius: BorderRadius.circular(8),
                                    //                                   child: Image.asset('assets/images/media1.png',fit: BoxFit.cover,)
                                    //                               ),
                                    //                             ),
                                    //                             const SizedBox(width: 15,),
                                    //                             Text(
                                    //                               'English',
                                    //                               style: setTextStyle(14, FontWeight.w600),
                                    //                             ),
                                    //                           ],
                                    //                         ),
                                    //                       ),
                                    //                       const SizedBox(width: 8),
                                    //                       expandableControllerList.expanded ?
                                    //                       const Icon(
                                    //                         Icons.keyboard_arrow_up_rounded,
                                    //                       ):
                                    //                       const Icon(
                                    //                         Icons.keyboard_arrow_down_rounded,
                                    //                       ),
                                    //
                                    //
                                    //                     ],
                                    //                   ),
                                    //                 ),
                                    //                 // Row(
                                    //                 //   children: [
                                    //                 //     const Icon(
                                    //                 //       Icons.access_time_rounded,
                                    //                 //       size: 18,
                                    //                 //     ),
                                    //                 //     const SizedBox(width: 5),
                                    //                 //     Text(
                                    //                 //       '${filteredCourseDetailsList[index].durationValue} ${filteredCourseDetailsList[index].durationUnit.toString().toLowerCase()}',
                                    //                 //       style: setTextStyle(
                                    //                 //           14, FontWeight.w400),
                                    //                 //     ),
                                    //                 //   ],
                                    //                 // )
                                    //               ],
                                    //             ),
                                    //           ),
                                    //         ),
                                    //         collapsed: Container(),
                                    //         expanded: Padding(
                                    //           padding: const EdgeInsets.symmetric(vertical: 5,),
                                    //           child: Column(
                                    //             children: [
                                    //               Container(
                                    //                 decoration: BoxDecoration(
                                    //                   borderRadius: BorderRadius.circular(5),
                                    //                   color: appColorSeaBlueLight,
                                    //                 ),
                                    //                 child: Padding(
                                    //                   padding: const EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                                    //                   child: Row(
                                    //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //                     children: [
                                    //                       Flexible(
                                    //                         child: Text(
                                    //                           'Identification of uppercase and lowercase and letter of Aa Bb Cc Identification of uppercase and lowercase and letter of Aa Bb Cc ',
                                    //                           style: setTextStyle(10, FontWeight.w500,),
                                    //                           maxLines: 3,
                                    //                           overflow: TextOverflow.ellipsis,
                                    //                         ),
                                    //                       ),
                                    //                       const SizedBox(width: 10,),
                                    //                       GestureDetector(
                                    //                         onTap: (){
                                    //                         },
                                    //                         child: const Icon(
                                    //                               Icons.check_circle,
                                    //                               color: (Colors.green),
                                    //                               size: 18,
                                    //                             ),
                                    //                       ),
                                    //
                                    //                     ],
                                    //                   ),
                                    //                 ),
                                    //               ),
                                    //             ],
                                    //           ),
                                    //         )
                                    //     ),
                                    // ),
                                    //     Padding(
                                    //     padding: const EdgeInsets.only(top: 10, bottom: 10, left: 0, right: 0),
                                    //     child: ExpandablePanel(
                                    //         // controller: expandableControllerList[index]..addListener(() {
                                    //         //   setState(() {});
                                    //         // }),
                                    //         controller: expandableControllerList..addListener(() {
                                    //           setState(() {});
                                    //         }),
                                    //         theme: const ExpandableThemeData(
                                    //             hasIcon: false,
                                    //             useInkWell: false,
                                    //             animationDuration:
                                    //             Duration(milliseconds: 200)),
                                    //         header: Container(
                                    //           // decoration: BoxDecoration(
                                    //           //   borderRadius: expandableControllerList.expanded
                                    //           //       ? const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))
                                    //           //       : BorderRadius.circular(10),
                                    //           //   color: appColorCream,
                                    //           // ),
                                    //           child: Padding(
                                    //             padding: const EdgeInsets.only(top: 5,bottom: 5,right: 10),
                                    //             child: Row(
                                    //               crossAxisAlignment: CrossAxisAlignment.start,
                                    //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //               children: [
                                    //                 Flexible(
                                    //                   child: Row(
                                    //                     crossAxisAlignment: CrossAxisAlignment.center,
                                    //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //                     children: [
                                    //                       Flexible(
                                    //                         child: Row(
                                    //                           crossAxisAlignment: CrossAxisAlignment.center,
                                    //                           children: [
                                    //                             SizedBox(
                                    //                               width:  50,
                                    //                               height: 50,
                                    //                               child: ClipRRect(
                                    //                                   borderRadius: BorderRadius.circular(8),
                                    //                                   child: Image.asset('assets/images/media1.png',fit: BoxFit.cover,)
                                    //                               ),
                                    //                             ),
                                    //                             const SizedBox(width: 15,),
                                    //                             Text(
                                    //                               'English',
                                    //                               style: setTextStyle(14, FontWeight.w600),
                                    //                             ),
                                    //                           ],
                                    //                         ),
                                    //                       ),
                                    //                       const SizedBox(width: 8),
                                    //                       expandableControllerList.expanded ?
                                    //                       const Icon(
                                    //                         Icons.keyboard_arrow_up_rounded,
                                    //                       ):
                                    //                       const Icon(
                                    //                         Icons.keyboard_arrow_down_rounded,
                                    //                       ),
                                    //
                                    //
                                    //                     ],
                                    //                   ),
                                    //                 ),
                                    //                 // Row(
                                    //                 //   children: [
                                    //                 //     const Icon(
                                    //                 //       Icons.access_time_rounded,
                                    //                 //       size: 18,
                                    //                 //     ),
                                    //                 //     const SizedBox(width: 5),
                                    //                 //     Text(
                                    //                 //       '${filteredCourseDetailsList[index].durationValue} ${filteredCourseDetailsList[index].durationUnit.toString().toLowerCase()}',
                                    //                 //       style: setTextStyle(
                                    //                 //           14, FontWeight.w400),
                                    //                 //     ),
                                    //                 //   ],
                                    //                 // )
                                    //               ],
                                    //             ),
                                    //           ),
                                    //         ),
                                    //         collapsed: Container(),
                                    //         expanded: Padding(
                                    //           padding: const EdgeInsets.symmetric(vertical: 5,),
                                    //           child: Column(
                                    //             children: [
                                    //               Container(
                                    //                 decoration: BoxDecoration(
                                    //                   borderRadius: BorderRadius.circular(5),
                                    //                   color: appColorSeaBlueLight,
                                    //                 ),
                                    //                 child: Padding(
                                    //                   padding: const EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                                    //                   child: Row(
                                    //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //                     children: [
                                    //                       Flexible(
                                    //                         child: Text(
                                    //                           'Identification of uppercase and lowercase and letter of Aa Bb Cc Identification of uppercase and lowercase and letter of Aa Bb Cc ',
                                    //                           style: setTextStyle(10, FontWeight.w500,),
                                    //                           maxLines: 3,
                                    //                           overflow: TextOverflow.ellipsis,
                                    //                         ),
                                    //                       ),
                                    //                       const SizedBox(width: 10,),
                                    //                       GestureDetector(
                                    //                         onTap: (){
                                    //                         },
                                    //                         child: const Icon(
                                    //                               Icons.check_circle,
                                    //                               color: (Colors.green),
                                    //                               size: 18,
                                    //                             ),
                                    //                       ),
                                    //
                                    //                     ],
                                    //                   ),
                                    //                 ),
                                    //               ),
                                    //             ],
                                    //           ),
                                    //         )
                                    //     ),
                                    // ),
                                    //     Padding(
                                    //     padding: const EdgeInsets.only(top: 10, bottom: 10, left: 0, right: 0),
                                    //     child: ExpandablePanel(
                                    //         // controller: expandableControllerList[index]..addListener(() {
                                    //         //   setState(() {});
                                    //         // }),
                                    //         controller: expandableControllerList..addListener(() {
                                    //           setState(() {});
                                    //         }),
                                    //         theme: const ExpandableThemeData(
                                    //             hasIcon: false,
                                    //             useInkWell: false,
                                    //             animationDuration:
                                    //             Duration(milliseconds: 200)),
                                    //         header: Container(
                                    //           // decoration: BoxDecoration(
                                    //           //   borderRadius: expandableControllerList.expanded
                                    //           //       ? const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10))
                                    //           //       : BorderRadius.circular(10),
                                    //           //   color: appColorCream,
                                    //           // ),
                                    //           child: Padding(
                                    //             padding: const EdgeInsets.only(top: 5,bottom: 5,right: 10),
                                    //             child: Row(
                                    //               crossAxisAlignment: CrossAxisAlignment.start,
                                    //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //               children: [
                                    //                 Flexible(
                                    //                   child: Row(
                                    //                     crossAxisAlignment: CrossAxisAlignment.center,
                                    //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //                     children: [
                                    //                       Flexible(
                                    //                         child: Row(
                                    //                           crossAxisAlignment: CrossAxisAlignment.center,
                                    //                           children: [
                                    //                             SizedBox(
                                    //                               width:  50,
                                    //                               height: 50,
                                    //                               child: ClipRRect(
                                    //                                   borderRadius: BorderRadius.circular(8),
                                    //                                   child: Image.asset('assets/images/media1.png',fit: BoxFit.cover,)
                                    //                               ),
                                    //                             ),
                                    //                             const SizedBox(width: 15,),
                                    //                             Text(
                                    //                               'English',
                                    //                               style: setTextStyle(14, FontWeight.w600),
                                    //                             ),
                                    //                           ],
                                    //                         ),
                                    //                       ),
                                    //                       const SizedBox(width: 8),
                                    //                       expandableControllerList.expanded ?
                                    //                       const Icon(
                                    //                         Icons.keyboard_arrow_up_rounded,
                                    //                       ):
                                    //                       const Icon(
                                    //                         Icons.keyboard_arrow_down_rounded,
                                    //                       ),
                                    //
                                    //
                                    //                     ],
                                    //                   ),
                                    //                 ),
                                    //                 // Row(
                                    //                 //   children: [
                                    //                 //     const Icon(
                                    //                 //       Icons.access_time_rounded,
                                    //                 //       size: 18,
                                    //                 //     ),
                                    //                 //     const SizedBox(width: 5),
                                    //                 //     Text(
                                    //                 //       '${filteredCourseDetailsList[index].durationValue} ${filteredCourseDetailsList[index].durationUnit.toString().toLowerCase()}',
                                    //                 //       style: setTextStyle(
                                    //                 //           14, FontWeight.w400),
                                    //                 //     ),
                                    //                 //   ],
                                    //                 // )
                                    //               ],
                                    //             ),
                                    //           ),
                                    //         ),
                                    //         collapsed: Container(),
                                    //         expanded: Padding(
                                    //           padding: const EdgeInsets.symmetric(vertical: 5,),
                                    //           child: Column(
                                    //             children: [
                                    //               Container(
                                    //                 decoration: BoxDecoration(
                                    //                   borderRadius: BorderRadius.circular(5),
                                    //                   color: appColorSeaBlueLight,
                                    //                 ),
                                    //                 child: Padding(
                                    //                   padding: const EdgeInsets.only(left: 15,right: 15,top: 10,bottom: 10),
                                    //                   child: Row(
                                    //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    //                     children: [
                                    //                       Flexible(
                                    //                         child: Text(
                                    //                           'Identification of uppercase and lowercase and letter of Aa Bb Cc Identification of uppercase and lowercase and letter of Aa Bb Cc ',
                                    //                           style: setTextStyle(10, FontWeight.w500,),
                                    //                           maxLines: 3,
                                    //                           overflow: TextOverflow.ellipsis,
                                    //                         ),
                                    //                       ),
                                    //                       const SizedBox(width: 10,),
                                    //                       GestureDetector(
                                    //                         onTap: (){
                                    //                         },
                                    //                         child: const Icon(
                                    //                               Icons.check_circle,
                                    //                               color: (Colors.green),
                                    //                               size: 18,
                                    //                             ),
                                    //                       ),
                                    //
                                    //                     ],
                                    //                   ),
                                    //                 ),
                                    //               ),
                                    //             ],
                                    //           ),
                                    //         )
                                    //     ),
                                    // ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  options: CarouselOptions(
                    initialPage: currentIndex,
                    height: animationsHeight == 0 ? height * 0.78 : height * 0.73,
                    viewportFraction: 1.0,
                   // aspectRatio: 9/16,
                    autoPlay: false,
                    reverse: true,
                    enableInfiniteScroll: true,
                    autoPlayAnimationDuration: const Duration(milliseconds: 1000),
                    onPageChanged: (index , reason){
                      setState(() {
                        currentIndex = index;
                      });
                    }
                  )
              )

            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
      padding: const EdgeInsets.only(top:10,bottom: 10,left: 40,right: 40),
      child:  yellowRoundedButton(viewPlanner, 'View Planner'),)

    );
  }

  viewPlanner(){
    nextScreen(context, const DailyPlanner());
  }

  filterFunction(){
    animationsHeight = (animationsHeight == 50 ? 0: 50) ;
    setState(() {

    });
    // if(_controller.isCompleted){
    //   _controller.reverse();
    //   isVisible = true;
    // }
    // else{
    // _controller.forward();
    // isVisible = false;
    // }
    // setState(() {
    //   _controller.dispose();
    // });
  }

}
