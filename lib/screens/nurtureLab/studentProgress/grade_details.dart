import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/filters.dart';
import 'package:caprics/widgets/nurtureLab/class_details_categories/category_1.dart';
import 'package:caprics/widgets/nurtureLab/class_details_categories/category_2.dart';
import 'package:caprics/widgets/nurtureLab/class_details_categories/category_3.dart';
import 'package:caprics/widgets/textWidgets/tab_bar_text.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

import '../../../models/categoryModels/course.dart';
import '../../../models/categoryModels/course_category.dart';
import '../../../models/gradeModels/grade.dart';

class GradeDetails extends StatefulWidget {
  GradeModel grade;
  List<CourseCategoryModel> uniqueCategories = [];
  List<CourseModel> courses = [];
  GradeDetails(this.grade, this.uniqueCategories, this.courses, {super.key});

  @override
  State<GradeDetails> createState() => _GradeDetailsState();
}

class _GradeDetailsState extends State<GradeDetails>
    with TickerProviderStateMixin {
  late TabController tabController;
  TextStyle selectedStyle = setTextStyle(14, FontWeight.w600, appColorYellow),
      unselectedStyle = setTextStyle(14, FontWeight.w600);
  final List subjects = ['All', 'English', 'Physics', 'Maths'];
  String? selectedSubject; // = 'All';
  @override
  void initState() {
    super.initState();
    print(widget.uniqueCategories.length);
    tabController =
        TabController(length: widget.uniqueCategories.length, vsync: this);
  }

  List categoryWidgets = const [Category1(), Category2(), Category3()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            getBackButtonSliverAppBar(context, widget.grade.sectionName,
                search: true)
          ],
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButton2(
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
                          ),
                          iconStyleData: const IconStyleData(
                              icon: Icon(Icons.keyboard_arrow_down_rounded)),
                          hint: Text(
                            '-- select --',
                            style: setTextStyle(
                                12.0, FontWeight.w700, Colors.grey),
                          ),
                          items: subjects.map((subject) {
                            return DropdownMenuItem(
                                value: subject,
                                child: Text(
                                  subject,
                                  style: setTextStyle(14.0, FontWeight.w400),
                                ));
                          }).toList(),
                          onChanged: (changedSubject) {
                            setState(() {
                              selectedSubject = changedSubject as String;
                            });
                          },
                          dropdownStyleData: DropdownStyleData(
                            maxHeight: 150,
                            scrollbarTheme: ScrollbarThemeData(
                              radius: const Radius.circular(40),
                              thickness: MaterialStateProperty.all<double>(6),
                              thumbVisibility:
                                  MaterialStateProperty.all<bool>(true),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      // GestureDetector(
                      //   onTap: () {
                      //     showFiltersBottomSheet(context);
                      //   },
                      //   child: Container(
                      //     decoration: BoxDecoration(
                      //         border: Border.all(
                      //             color: const Color.fromRGBO(26, 35, 47, 0.1),
                      //             width: 1),
                      //         borderRadius: BorderRadius.circular(20)),
                      //     height: 50,
                      //     width: 35,
                      //     // padding: EdgeInsets.all(8),
                      //     child: Padding(
                      //       padding: const EdgeInsets.symmetric(horizontal: 5),
                      //       child: Image.asset(
                      //         'assets/icons/filter.png',
                      //         scale: 1.6,
                      //       ),
                      //     ),
                      //   ),
                      // )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Container(
                    height: 60,
                    // width: double.maxFinite,
                    decoration: BoxDecoration(
                        color: appColorYellow.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(100)),
                    child: TabBar(
                        controller: tabController,
                        // isScrollable: true,
                        splashFactory: NoSplash.splashFactory,
                        dividerColor: Colors.transparent,
                        indicatorColor: Colors.transparent,
                        indicatorWeight: 0.1,
                        padding: const EdgeInsets.all(5),
                        labelPadding: const EdgeInsets.symmetric(vertical: 0),
                        labelColor: Colors.black,
                        labelStyle: setTextStyle(12, FontWeight.w600),
                        unselectedLabelStyle: setTextStyle(12, FontWeight.w400),
                        indicator: BoxDecoration(
                            color: appColorYellow,
                            borderRadius: BorderRadius.circular(100)),
                        onTap: (index) {
                          setState(() {});
                        },
                        tabs: [
                          for (int i = 0;
                              i < widget.uniqueCategories.length;
                              i++)
                            Text(widget.uniqueCategories[i].name)
                          // tabBarText(widget.uniqueCategories[i].name, i,
                          //     tabController.index)
                        ]),
                  ),
                  categoryWidgets.elementAt(tabController.index)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
