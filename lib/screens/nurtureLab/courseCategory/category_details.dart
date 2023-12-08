import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/categoryModels/course.dart';
import 'package:caprics/screens/nurtureLab/courseCategory/course_details.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class CategoryDetails extends StatefulWidget {
  final List<CourseModel> courses;
  final String categoryId, categoryName;
  const CategoryDetails(
      {required this.courses,
      required this.categoryId,
      required this.categoryName,
      super.key});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  late final List<CourseModel> courses;
  ExpandableController expandableController = ExpandableController();
  String? selectedClass, selectedSubject;
  List<String> classList = ['Class 1', 'Class 2', 'Class 3'];
  List<String> subjectList = ['English', 'Urdu', 'Maths', 'Physics', 'Art'];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    courses = widget.courses;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            getBackButtonSliverAppBar(context, widget.categoryName,
                search: true)
          ],
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: 9,
                        child: DropdownButtonFormField(
                          isExpanded: true,
                          value: selectedClass,
                          menuMaxHeight: 150,
                          hint: Text(
                            'Class',
                            style: setTextStyle(
                                12.0, FontWeight.w700, Colors.grey),
                          ),
                          icon: const Icon(Icons.keyboard_arrow_down),
                          items: classList.map((String item) {
                            return DropdownMenuItem(
                                value: item,
                                child: Text(
                                  item,
                                  style: setTextStyle(14.0, FontWeight.w400),
                                ));
                          }).toList(),
                          onChanged: (String? gender) {
                            setState(() {
                              selectedClass = gender!;
                            });
                          },
                          validator: (String? loc) {
                            //debugPrint('location: $loc');
                            if (loc == null) {
                              return 'Please select a gender.';
                            }
                            return null;
                          },
                          decoration: textInputDecoration.copyWith(),
                        ),
                      ),
                      const Expanded(flex: 1, child: SizedBox()),
                      Expanded(
                        flex: 9,
                        child: DropdownButtonFormField(
                          isExpanded: true,
                          value: selectedSubject,
                          menuMaxHeight: 150,
                          hint: Text(
                            'Subject',
                            style: setTextStyle(
                                12.0, FontWeight.w700, Colors.grey),
                          ),
                          icon: const Icon(Icons.keyboard_arrow_down),
                          items: subjectList.map((String item) {
                            return DropdownMenuItem(
                                value: item,
                                child: Text(
                                  item,
                                  style: setTextStyle(14.0, FontWeight.w400),
                                ));
                          }).toList(),
                          onChanged: (String? lang) {
                            setState(() {
                              selectedSubject = lang!;
                            });
                          },
                          validator: (String? loc) {
                            //debugPrint('location: $loc');
                            if (loc == null) {
                              return 'Please select a language.';
                            }
                            return null;
                          },
                          decoration: textInputDecoration.copyWith(),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 5,
                              childAspectRatio: 0.7),
                      itemCount: widget.courses.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            nextScreen(context, const CourseDetails());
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
                                      ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          child: Padding(
                                            padding: const EdgeInsets.all(5.0),
                                            child: Image.asset(
                                              'assets/images/course.png',
                                              fit: BoxFit.fill,
                                            ),
                                          )),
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
                                            child: Text(
                                              'Grade 1',
                                              style: setTextStyle(
                                                  10, FontWeight.w500),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 10,
                                        left: 10,
                                        child: Container(
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(40),
                                              color: const Color.fromRGBO(
                                                  255, 231, 247, 1)),
                                          child: Row(
                                            children: [
                                              Container(
                                                decoration: const BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Color.fromRGBO(
                                                        255, 211, 241, 1)),
                                                height: 25,
                                                padding:
                                                    const EdgeInsets.all(5),
                                                child: Image.asset(
                                                  'assets/icons/category1.png',
                                                  fit: BoxFit.fill,
                                                ),
                                              ),
                                              const SizedBox(
                                                width: 3,
                                              ),
                                              Text(
                                                'Category 1',
                                                style: setTextStyle(
                                                    10, FontWeight.w500),
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 5),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Flexible(
                                                  child: Text(
                                                'What are things made of',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: setTextStyle(
                                                    14, FontWeight.w600),
                                              )),
                                              const SizedBox(
                                                width: 10,
                                              ),
                                              Container(
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            26),
                                                    color: const Color.fromRGBO(
                                                        141, 205, 251, 1)),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8,
                                                        vertical: 2),
                                                child: Text(
                                                  'Physics',
                                                  style: setTextStyle(
                                                      10, FontWeight.w500),
                                                ),
                                              )
                                            ],
                                          ),
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                'assets/icons/duration.svg',
                                                height: 16,
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Text('20 Minutes',
                                                  style: setTextStyle(
                                                      11, FontWeight.w400)),
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              (index % 2) == 0
                                                  ? const ImageIcon(
                                                      AssetImage(
                                                          'assets/icons/loop.png'),
                                                      color: Color.fromRGBO(
                                                          155, 155, 155, 1),
                                                    )
                                                  : ImageIcon(
                                                      const AssetImage(
                                                          'assets/icons/loopDone.png'),
                                                      color: appColorYellow,
                                                    ),
                                              const SizedBox(
                                                width: 3,
                                              ),
                                              CircularPercentIndicator(
                                                radius: 14.0,
                                                lineWidth: 3.0,
                                                percent: 0.50,
                                                center: Text(
                                                  "50%",
                                                  style: setTextStyle(
                                                      10,
                                                      FontWeight.w500,
                                                      appColorGreen),
                                                ),
                                                progressColor: appColorGreen,
                                                backgroundColor:
                                                    const Color.fromRGBO(
                                                        155, 155, 155, 1),
                                              ),
                                            ],
                                          ),
                                        ])),
                              ],
                            ),
                          ),
                        );
                      }),
                  const SizedBox(
                    height: 10,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
