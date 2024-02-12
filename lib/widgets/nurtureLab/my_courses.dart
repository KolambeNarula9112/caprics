import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_course.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/add_tabs.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/get_categories.dart';
import 'package:caprics/widgets/circular_percent_indicator.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyCourses extends StatefulWidget {
  const MyCourses({super.key});

  @override
  State<MyCourses> createState() => _MyCoursesState();
}

class _MyCoursesState extends State<MyCourses> {
  List<AssignedCoursesAllCategoriesModel> allCategories = [];
  List<CourseCategoryModel> categories = [];
  List uniqueCategories = [];
  bool categoriesFetched = false;

  @override
  void initState() {
    super.initState();
    getCategories().then((value) {
      for (int i = 0; i < value.length; i++) {
        for (int j = 0; j < value[i].bundle.courseCategoryIds.length; j++) {
          if (!categories.contains(value[i].bundle.courseCategoryIds[j]) &&
              !uniqueCategories.contains(value[i].bundle.courseCategoryIds[j].id)) {
            categories.add(value[i].bundle.courseCategoryIds[j]);
            uniqueCategories.add(value[i].bundle.courseCategoryIds[j].id);
          }}}
      categoriesFetched = true;
      if(mounted) {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: categoriesFetched?
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: TextFormField(
                decoration: textInputDecoration.copyWith(
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 20),
                  hintText: 'Search...',
                  hintStyle: setTextStyle(14, FontWeight.w400),
                  suffixIcon: const Padding(
                    padding:
                    EdgeInsets.only(top: 12, bottom: 12, right: 20),
                    child:
                    ImageIcon(AssetImage('assets/icons/search.png')),
                  ),
                ),
              ),
            ),
            Text('Created Courses', style: setTextStyle(20, FontWeight.w600)),
            GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 5,
                  mainAxisExtent: 240
                ),
                itemCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Card(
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
                                  borderRadius: BorderRadius.circular(10),
                                  child: Padding(
                                    padding: const EdgeInsets.all(5.0),
                                    child: Image.asset('assets/images/course.png', fit: BoxFit.fill,),
                                  )
                              ),
                              Positioned(
                                top: 10,
                                left: 10,
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(40),
                                      color: appColorYellow
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                    child: Text('Grade 1', style: setTextStyle(10, FontWeight.w500),),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                left: 10,
                                child: Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(40),
                                      color: const Color.fromRGBO(255, 231, 247, 1)
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Color.fromRGBO(255, 211, 241, 1)
                                        ),
                                        height: 25,
                                        padding: const EdgeInsets.all(5),
                                        child: Image.asset('assets/icons/category1.png', fit: BoxFit.fill,),
                                      ),
                                      const SizedBox(width: 3,),
                                      Text('Category 1', style: setTextStyle(10, FontWeight.w500),),
                                      const SizedBox(width: 5,)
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
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(child: Text('What are things made of', maxLines: 1, overflow: TextOverflow.ellipsis, style: setTextStyle(15, FontWeight.w600),)),
                                      const SizedBox(width: 10,),
                                      Container(
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(26),
                                            color: const Color.fromRGBO(141, 205, 251, 1)
                                        ),
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                        child: Text('Physics', style: setTextStyle(12, FontWeight.w500),),
                                      )
                                    ],
                                  ),
                                  const SizedBox(height: 10,),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          SvgPicture.asset('assets/icons/duration.svg', height: 18,),
                                          const SizedBox(width: 5,),
                                          Text('20 Minutes', style: setTextStyle(12, FontWeight.w400)),
                                        ],
                                      ),
                                      getCircularPercentIndicatorWidget(0.5, "50%"),
                                    ],
                                  ),
                                ]
                            )
                        ),
                      ],
                    ),
                  );
                }
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(0),
                      shape: const CircleBorder(),
                    ),
                    onPressed: (){
                      nextScreen(context, AddCourse(categories: categories,));
                      // nextScreen(context, const AddTabs(subtopicId: '65ab74298175e99e186e7b03'));
                    },
                    child: Container(
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color.fromRGBO(251, 227, 165, 1),
                                  Color.fromRGBO(255, 195, 39, 1)
                                ]
                            )
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(Icons.add, size: 40,color: Colors.white,),
                        )
                    )
                ),
              ),
            ),
          ],
        ),
      ):
      Center(child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: CircularProgressIndicator(color: appColorYellow,),
      ),),
    );
  }
}
