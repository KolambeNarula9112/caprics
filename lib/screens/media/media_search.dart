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
  List<Widget>? buildActions(BuildContext context) {
    return [
      Container(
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
                if (query.isEmpty) {
                        close(context, '');
                      } else {
                        query = '';
                        showSuggestions(context);
                      }
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset('assets/icons/mic.png', height: 20,),
              ))
        ),
      ),
      const SizedBox(width: 10,)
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
    return Container();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // List<CourseModel> suggestions = courses.where((course) {
    //   final input = query.toLowerCase();
    //   final courseName = course.name.toLowerCase();
    //
    //   return courseName.contains(input);
    // }).toList();

    List suggestions = [
      {
        'title': "document",
      },
      {
        'title': "document",
      },
      {
        'title': "document",
      },
      {
        'title': "document",
      },
    ];

    return ListView.builder(
      itemCount: suggestions.length,
      shrinkWrap: true,
      itemExtent: 45,
      itemBuilder: (context, index) {
        // CourseModel currentCourse = suggestions[index];
        final suggestionItem = suggestions[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            children: [
              Image.asset('assets/icons/clock.png',height: 20,color: Colors.black,),
              const SizedBox(width: 15,),
              Text(suggestionItem['title'],style: setTextStyle(18, FontWeight.w500),),
              const Spacer(),
              Image.asset('assets/icons/cross.png',height: 15,)
            ],
          ),
        );
      },
    );
  }

}