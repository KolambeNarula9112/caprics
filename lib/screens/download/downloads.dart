import 'dart:convert';
import 'dart:io';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/helperFunctions/offlineSync/delete_course_data.dart';
import 'package:caprics/models/downloads/downloaded_course.dart';
import 'package:caprics/screens/download/downloaded_course_details.dart';
import 'package:caprics/stateManagementProviders/downloads/downloaded_courses_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:storage_space/storage_space.dart';

class Downloads extends StatefulWidget {
  const Downloads({super.key});

  @override
  State<Downloads> createState() => _DownloadsState();
}

class _DownloadsState extends State<Downloads> {

  List<DownloadedCourse> downloadedCourses = [];

  @override
  void initState() {
    super.initState();
    // getDownloadedCourses();
    Provider.of<DownloadedCoursesProvider>(context, listen: false).getDownloadedCourses();
  }

  getDownloadedCourses() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if(sharedPreferences.get(Constants.downloadedCoursesKey) != null) {
      var courses = sharedPreferences.get(Constants.downloadedCoursesKey);
      downloadedCourses = List.from(jsonDecode(courses as String)).map((e) => DownloadedCourse.fromJson(e)).toList();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Downloads'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Consumer<DownloadedCoursesProvider>(
                  builder: (context, value, child) {
                    downloadedCourses = value.downloadedCourses;
                    return downloadedCourses.isNotEmpty? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Courses', style: setTextStyle(20, FontWeight.w600)),
                            Text('View all', style: setTextStyle(12, FontWeight.w500)),
                          ],
                        ),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Wrap(
                              spacing: 10,
                              children: downloadedCourses.map((course) => Column(
                                children: [
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width*0.6,
                                    child: GestureDetector(
                                      onTap: () {
                                        nextScreen(context, DownloadedCourseDetails(downloadedCourse: course));
                                      },
                                      child: Card(
                                        surfaceTintColor: Colors.white,
                                        color: Colors.white,
                                        child: Column(
                                          children: [
                                            Stack(
                                              children: [
                                                ClipRRect(
                                                    borderRadius: BorderRadius.circular(15),
                                                    child: SizedBox(
                                                        height: 150,
                                                        width: double.maxFinite,
                                                        child: Image.file(File(course.thumbnailPath!.replaceAll('%20', ' ')), fit: BoxFit.cover))
                                                ),
                                                Positioned(
                                                  left: 10,
                                                  top: 10,
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                        color: appColorYellow,
                                                        borderRadius: BorderRadius.circular(100)
                                                    ),
                                                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                    child: Text(course.className ?? '', style: setTextStyle(10, FontWeight.w500)),
                                                  ),
                                                ),
                                                Positioned(
                                                  left: 10,
                                                  bottom: 10,
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                        color: getColorFromHexString(course.courseCategory?.colorCode),
                                                        borderRadius: BorderRadius.circular(100)
                                                    ),
                                                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                    child: Row(
                                                      children: [
                                                        Image.file(File((course.courseCategory?.iconPath ?? '').replaceAll('%20', ' ')), fit: BoxFit.cover, height: 20),
                                                        const SizedBox(width: 4),
                                                        Text(course.courseCategory?.categoryName ?? '', style: setTextStyle(10, FontWeight.w500)),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(left: 10, right: 5, top: 5, bottom: 10),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Flexible(
                                                          flex: 4,
                                                          child: Text(course.courseName ?? '', style: setTextStyle(14, FontWeight.w500), softWrap: true)
                                                      ),
                                                      const SizedBox(width: 4),
                                                      Flexible(
                                                        flex: 3,
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                              color: getColorFromHexString(course.subjectColorCode),
                                                              borderRadius: BorderRadius.circular(100)
                                                          ),
                                                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                                          child: Text(course.subjectName ?? '', style: setTextStyle(10, FontWeight.w500)),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 8),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      (course.durationUnit != null && course.durationValue != null)?
                                                      Row(
                                                        children: [
                                                          Image.asset('assets/icons/clock.png', scale: 2.5, color: Colors.black),
                                                          const SizedBox(width: 4),
                                                          Text('${course.durationValue ?? ''} ${course.durationUnit ?? ''}', style: setTextStyle(12, FontWeight.w500))
                                                        ],
                                                      ):
                                                      const SizedBox(),
                                                      InkWell(
                                                          onTap: (){
                                                            deleteCourseData(context, course);
                                                          },
                                                          child: Container(
                                                              decoration: BoxDecoration(
                                                                  color: Colors.red[400],
                                                                  shape: BoxShape.circle
                                                              ),
                                                              padding: const EdgeInsets.all(4),
                                                              child: const Icon(Icons.delete, color: Colors.white, size: 20))
                                                      ),
                                                      // getCircularPercentIndicatorWidget(0.25, '25 %')
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )).toList()
                            // [
                            //   for(int i=0; i<10; i++)
                            //     ,
                            // ],
                          ),
                        ),
                        const SizedBox(height: 15),
                        InkWell(
                          onTap: () async {

                            StorageSpace storageSpace = await getStorageSpace(
                              lowOnSpaceThreshold: 2 * 1024 * 1024 * 1024, // 2GB
                              fractionDigits: 1,
                            );
                            debugPrint('!@# space ${storageSpace.free}');
                            debugPrint('!@# space ${storageSpace.freeSize}');
                            debugPrint('!@# space ${storageSpace.total}');
                            debugPrint('!@# space ${storageSpace.totalSize}');

                            // SharedPreferences sharedPref = await SharedPreferences.getInstance();
                            // var data = sharedPref.getString(Constants.downloadedCoursesKey);
                            //
                            // debugPrint('!@# ${(Uint8List.fromList(utf8.encode('₹')))}');
                            // // debugPrint('!@# ${downloadedCourses[0].topics[0].subtopics[0].tabs[0].pages[2].toJson()}');
                            int len =0 ;
                            try{
                              len = await File('abc').length();
                            } catch (e) {
                              Exception(PathNotFoundException);
                              // debugPrint('in exvep');
                            }

                            debugPrint('!@# $len');
                          },
                          child: Text('Download', style: setTextStyle(25, FontWeight.bold),),
                        )

                      ],
                    ):
                    const SizedBox.shrink();
                  }
                ),
                // if(downloadedCourse.isNotEmpty)

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Media', style: setTextStyle(20, FontWeight.w600)),
                    Text('View all', style: setTextStyle(12, FontWeight.w500)),
                  ],
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Wrap(
                    spacing: 10,
                    children: [
                      for(int i=0; i<2; i++)
                        SizedBox(
                          width: MediaQuery.of(context).size.width*0.45,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                  height: 100,
                                  width: double.maxFinite,
                                  child: Image.asset('assets/images/course.png', fit: BoxFit.cover,)),
                              Text('What are things made of', style: setTextStyle(14, FontWeight.w500))
                            ],
                          ),
                        )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
