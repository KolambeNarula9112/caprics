
import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MediaSearchDelegate extends SearchDelegate {
//  final List<CourseModel> courses;
  //final List<CourseCategoryModel> categories;
  // MediaSearchDelegate(
  //    // this.courses,
  //    // this.categories
  //         {super.key});

  // getCurrentCategory(id) {
  //   for(var category in categories) {
  //     if(category.id == id){
  //       return category;
  //     }
  //   }
  // }

  @override
  ThemeData appBarTheme(BuildContext context) {
    return ThemeData(
      // for others(Android, Fuchsia)
      textTheme: TextTheme(
        // Use this to change the query's text style
        titleLarge: setTextStyle(15,FontWeight.w500),
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      inputDecorationTheme: InputDecorationTheme(
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        contentPadding: const EdgeInsets.only(left: 12,right: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        // Use this change the placeholder's text style
        hintStyle: setTextStyle(15,FontWeight.w500),
      ),

    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if(query.isNotEmpty)
        InkWell(
          onTap: (){
            if (query.isEmpty) {
              close(context, '');
            } else {
              query = '';
              showSuggestions(context);
            }
          },
          child: SizedBox(
              width: 15,
              height: 15,
              child: Image.asset('assets/icons/cross.png', ))),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.grey.withOpacity(.30),
                    offset: const Offset(1, 10),
                    blurRadius: 40,
                    spreadRadius: 2
                )
              ]
          ),
          child: Align(
            alignment: Alignment.center,
            child: InkWell(
                onTap: (){
                  // if (query.isEmpty) {
                  //         close(context, '');
                  //       } else {
                  //         query = '';
                  //         showSuggestions(context);
                  //       }
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset('assets/icons/mic.png', height: 20,),
                ))
          ),
        ),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: (){
        close(context, '');
      },
      icon: SvgPicture.asset(
        'assets/icons/backArrow.svg',
        height: 18,
      ),
    );
  }

  @override
  Widget buildResults(BuildContext context) {

    List resultList = [
      {
        'titleImage': 'assets/images/media1.png',
        'soundImage': 'assets/icons/playVideo.png',
        'dec': "Maths",
      },
      {
        'titleImage': 'assets/images/media2.png',
        'soundImage': 'assets/icons/playMusic.png',
        'dec': "Poems",
      },
      {
        'titleImage': 'assets/images/media1.png',
        'soundImage': 'assets/icons/playVideo.png',
        'dec': "Maths",
      },
      {
        'titleImage': 'assets/images/media1.png',
        'soundImage': 'assets/icons/playVideo.png',
        'dec': "Maths",
      },
      {
        'titleImage': 'assets/images/media2.png',
        'soundImage': 'assets/icons/playMusic.png',
        'dec': "Poems",
      },
      {
        'titleImage': 'assets/images/media1.png',
        'soundImage': 'assets/icons/playVideo.png',
        'dec': "Maths",
      },
    ];

    return ListView.builder(
        shrinkWrap: true,
        itemCount: resultList.length,
        itemExtent: /*MediaQuery.of(context).size.width-*/220,
        itemBuilder: (context, index) {
          final gradeItem = resultList[index];
          return Card(
            surfaceTintColor: Colors.white,
            color: Colors.white,
            elevation: 4,
            child: Column(
              children: [
                Flexible(
                  child: Stack(
                    alignment: Alignment.center,
                    fit: StackFit.expand,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(gradeItem['titleImage'],fit: BoxFit.cover,),
                        ),
                      ),
                      Image.asset(gradeItem['soundImage'], scale: 1.5,),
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
                            child: Text('Grade', style: setTextStyle(10, FontWeight.w500),),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        left: 10,
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              color: appColorSkyBlue
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            child: Text('Math', style: setTextStyle(10, FontWeight.w500),),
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
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(child: Text('Poem on my school | My Pride | Proficient Poet', maxLines: 2, overflow: TextOverflow.ellipsis, style: setTextStyle(12, FontWeight.w500,appColorBlack.withOpacity(.80)),)),
                            const SizedBox(width: 10,),
                            InkWell(
                                onTap: (){
                                //  menuBottomSheet();
                                },
                                child: Image.asset('assets/icons/more.png', height: 15,)),
                          ],
                        ),
                        const SizedBox(height: 5,),
                        Flexible(child: Text('Lorem ipsum dolor sit amet consecrate Lorem ipsum dolor sit amet consectetur.', style: setTextStyle(12, FontWeight.w400))),
                      ]
                  ),
                ),
              ],
            ),
          );
        });

  }

  @override
  Widget buildSuggestions(BuildContext context) {
    List suggestionsList = [
      {
        'title': "document",
      },
      {
        'title': "cat",
      },
      {
        'title': "anil",
      },
      {
        'title': "heat",
      },
    ];

    List suggestions = suggestionsList.where((course) {
      final input = query.toLowerCase();
      final courseName = course['title'].toLowerCase();
      return courseName.contains(input);
    }).toList();

    return ListView.builder(
      itemCount: suggestions.length,
      shrinkWrap: true,
      itemExtent: 45,
      itemBuilder: (context, index) {
        // CourseModel currentCourse = suggestions[index];
        final suggestionItem = suggestions[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: InkWell(
            onTap: (){
             query = suggestionItem['title'];
              showResults(context);
            },
            child: Row(
              children: [
                Image.asset('assets/icons/clock.png',height: 20,color: Colors.black,),
                const SizedBox(width: 15,),
                Text(suggestionItem['title'],style: setTextStyle(18, FontWeight.w500),),
                const Spacer(),
                Image.asset('assets/icons/cross.png',height: 15,)
              ],
            ),
          ),
        );
      },
    );
  }

}