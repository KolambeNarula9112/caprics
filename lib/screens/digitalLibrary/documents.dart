import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/course_thumbnail_widget.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/sub_topic_details.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class Document extends StatefulWidget {
  const Document({super.key});

  @override
  State<Document> createState() => _DocumentState();
}

class _DocumentState extends State<Document> {
  final List<String> selectedClass = ['class1', 'class2',];
  String? classSelected;

  List gradeList = [
    {
      'titleImage': 'assets/images/media1.png',
      'title': 'What Are Things ',
      'dec': "Lorem Ipsum is simply dummy text Lorem Ipsum is simply dummy text of the simply",
    },
    {
      'titleImage': 'assets/images/media2.png',
      'title': 'What Are Things ',
      'dec': "Lorem Ipsum is simply dummy text Lorem Ipsum is simply dummy text of the simply",
    },
    {
      'titleImage': 'assets/images/media1.png',
      'title': 'What Are Things ',
      'dec': "Lorem Ipsum is simply dummy text Lorem Ipsum is simply dummy text of the simply",
    },
  ];
  List playList = [
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
    {
      'titleImage': 'assets/icons/doc_shape.png',
      'dec': "Families",
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: getBackButtonAppBar(context, 'Documents', back: true, search: true, searchFunction: searchFunction),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            child: Column(
              children: [
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: classSelected,
                  buttonStyleData: ButtonStyleData(
                      decoration: BoxDecoration(
                        border: Border.all(color: appColorYellow, width: 1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.only(right: 10, top: 5, bottom: 5)
                  ),
                  iconStyleData: const IconStyleData(icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  dropdownStyleData: DropdownStyleData(
                      maxHeight: 200,
                      scrollbarTheme: ScrollbarThemeData(thumbColor: MaterialStateProperty.all<Color>(appColorYellow)
                      )
                  ),
                  menuItemStyleData: const MenuItemStyleData(height: 40),
                  hint: Text('-- select --', style: setTextStyle(12.0, FontWeight.w700, Colors.grey),),
                  items: selectedClass.map((subject) {
                    return DropdownMenuItem(
                        value: subject,
                        child: Text(subject,
                          style: setTextStyle(14.0, FontWeight.w400),
                        ));
                  }).toList(),
                  onChanged: (changedSubject) {
                    setState(() {
                      classSelected = changedSubject;
                    });
                  },
                ),
                SizedBox(
                  height: 60,
                  child: ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: playList.length,
                      itemExtent: /*MediaQuery.of(context).size.width-*/
                      65,
                      itemBuilder: (context, index) {
                        final playListItem = playList[index];
                        if(playListItem != null){
                          return Padding(
                            padding: const EdgeInsets.only(left: 5, right: 5, top: 10, bottom: 0),
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage(playListItem['titleImage'],),
                                    fit: BoxFit.fill), ),
                              child: Text(playListItem['dec'],style: setTextStyle(8, FontWeight.w700,Colors.white),),
                              ),
                            );
                        }
                        else{
                          return SizedBox(
                            child: Center(
                                child: Text('PlayList Data is Empty',
                                  style: setTextStyle(15, FontWeight.w600),
                                )),
                          );
                        }

                      }),
                ),
                const SizedBox(height: 10,),
                GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 5,
                        childAspectRatio: 0.8),
                    itemCount: gradeList.length,
                    itemBuilder: (context, index) {
                      final gradeItem = gradeList[index];
                      return GestureDetector(
                        onTap: (){
                        //   nextScreen(
                        //       context,
                        //       // SubTopicDetails(
                        //       //     // widget.course,
                        //       //     // courseDetails.topics[i].topicName,
                        //       //     // widget.course.subjectId.colorCode,
                        //       //     // courseDetails.topics[i].subTopics[j],
                        //       //     // getStaffProgressByCourse
                        //       // ));
                         },
                        child: Card(
                          surfaceTintColor: Colors.white,
                          color: Colors.white,
                          elevation: 4,
                          child: Column(
                            children: [
                              Flexible(
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      child: ClipRRect(
                                          borderRadius: BorderRadius.circular(8),
                                          child: Image.asset(gradeItem['titleImage'],fit: BoxFit.cover,)
                                      ),
                                    ),
                                    Positioned(
                                      top: 10,
                                      left: 10,
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius:
                                            BorderRadius.circular(40),
                                            color: appColorYellow),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 5, vertical: 2),
                                          child: Text('Grade1',
                                            style: setTextStyle(10, FontWeight.w500),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 10,
                                      left: 10,
                                      child: Container(
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(40),
                                            color: appColorSkyBlue),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                          child: Text('Math', style: setTextStyle(10, FontWeight.w500),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            gradeItem['title'],
                                            maxLines: 2,
                                            overflow:
                                            TextOverflow.ellipsis,
                                            style: setTextStyle(10, FontWeight.w600),
                                          ),
                                        ),
                                        Image.asset('assets/icons/download_video.png',height: 20,)
                                      ],
                                    ),
                                    const SizedBox(height: 5),
                                    Flexible(
                                      child: Text(
                                        gradeItem['dec'],
                                        maxLines: 3,
                                        overflow:
                                        TextOverflow.ellipsis,
                                        style: setTextStyle(7, FontWeight.w400,appColorBlack.withOpacity(.50)),
                                      ),
                                    ),
                                    // if(widget.currentCategory.isAssignedToStudents && (isAssignAccess ?? false))
                                    //   Padding(
                                    //     padding: const EdgeInsets.only(top: 10, bottom: 5),
                                    //     child: Row(
                                    //       mainAxisAlignment: MainAxisAlignment.end,
                                    //       children: [
                                    //         InkWell(
                                    //           onTap: () {
                                    //             showAssignToClassBottomSheet(context, filteredCourses[index].gradeId.id, filteredCourses[index].id, filteredCourses[index].name);
                                    //           },
                                    //           child: Container(
                                    //             decoration: BoxDecoration(
                                    //                 borderRadius: BorderRadius.circular(20),
                                    //                 color: Colors.black
                                    //             ),
                                    //             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    //             child: Text(
                                    //               'Assign',
                                    //               style: setTextStyle(15, FontWeight.w500, Colors.white),
                                    //             ),
                                    //           ),
                                    //         ),
                                    //       ],
                                    //     ),
                                    //   ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
  searchFunction(){

  }
}
