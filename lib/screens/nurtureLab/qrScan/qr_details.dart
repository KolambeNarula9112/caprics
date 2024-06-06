import 'dart:collection';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/subjectModels/master_subject_model.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/course_details.dart';
import 'package:caprics/screens/nurtureLab/qrScan/qr_content.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/get_categories.dart';
import 'package:caprics/services/nurtureLab/get_qr_content.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/mediaPlayers/audio_player_view.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';

class QRDetails extends StatefulWidget {
  final String qrCodeId;
  const QRDetails({required this.qrCodeId, super.key});

  @override
  State<QRDetails> createState() => _QRDetailsState();
}

class _QRDetailsState extends State<QRDetails> with TickerProviderStateMixin {
  late Future getQrContentFuture;
  late List<AssignedCoursesAllCategoriesModel>
      assignedCoursesAllCategoriesModel;
  List<CourseCategoryModel> categories = [];
  List uniqueCategories = [];
  List<GradeModel> gradeList = [];
  List<MasterSubjectModel> subjects = [];
  List<String> courseIds = [];

  @override
  void initState() {
    super.initState();
    getQrContentFuture = getQRContent(context, widget.qrCodeId);
    getCategories().then((value) {
      assignedCoursesAllCategoriesModel = value;
      for (int i = 0; i < assignedCoursesAllCategoriesModel.length; i++) {
        if (assignedCoursesAllCategoriesModel[i].bundle != null) {
          for (int j = 0;
              j <
                  assignedCoursesAllCategoriesModel[i]
                      .bundle!
                      .courseCategoryIds
                      .length;
              j++) {
            if (!uniqueCategories.contains(assignedCoursesAllCategoriesModel[i]
                .bundle!
                .courseCategoryIds[j]
                .id)) {
              categories.add(assignedCoursesAllCategoriesModel[i]
                  .bundle!
                  .courseCategoryIds[j]);
              uniqueCategories.add(assignedCoursesAllCategoriesModel[i]
                  .bundle!
                  .courseCategoryIds[j]
                  .id);
            }
          }
          for (var course
              in assignedCoursesAllCategoriesModel[i].bundle!.courses) {
            if (!courseIds.contains(course.id)) {
              courseIds.add(course.id);
            }
          }
        }
      }
      if (mounted) {
        setState(() {});
      }
    });
    getGrades().then((value) {
      gradeList = value;
      setState(() {});
    });
    getMasterSubjects().then((value) {
      subjects = value;
      setState(() {});
    });
  }

  getSubjectName(subjectId) {
    for (MasterSubjectModel subject in subjects) {
      if (subject.id == subjectId) {
        return subject.name;
      }
    }
    return 'Subject Name';
  }

  getSubjectBgColorCode(subjectId) {
    for (MasterSubjectModel subject in subjects) {
      if (subject.id == subjectId) {
        return subject.colorCode;
      }
    }
    return #edbc07;
  }

  getSubjectCode(subjectId) {
    for (MasterSubjectModel subject in subjects) {
      if (subject.id == subjectId) {
        return subject.subjectCode;
      }
    }
    return "001";
  }

  getGradeName(gradeId) {
    for (GradeModel grade in gradeList) {
      if (grade.gradeId == gradeId) {
        return grade.gradeName;
      }
    }
    return '';
  }

  getCurrentCategory(String id) {
    for (int i = 0; i < categories.length; i++) {
      try {
        if (categories[i].id == id) {
          return categories[i];
        }
      } catch (e) {
        throw 'Category Not Found!';
      }
    }
  }

  getCategoryWidget(String id) {
    for (int i = 0; i < categories.length; i++) {
      if (categories[i].id == id) {
        return Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: getColorFromHexString(categories[i].colorCode)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(2),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Image.network(
                    Constants.capricsUploadsAPI + categories[i].logo,
                    fit: BoxFit.cover,
                    height: 15,
                  ),
                ),
              ),
              const SizedBox(width: 3),
              Text(
                categories[i].name,
                style: setTextStyle(10, FontWeight.w500),
              ),
              const SizedBox(width: 5)
            ],
          ),
        );
      }
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FutureBuilder(
        future: getQrContentFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError || snapshot.data == 'error') {
            Navigator.pop(context);
            showSnackbar(context, 'Could not fetch content!');
            return const SizedBox.shrink();
          } else if (!snapshot.hasData) {
            return Center(
                child: CircularProgressIndicator(color: appColorYellow));
          } else {
            // debugPrint('### ${snapshot.data}');
            final SplayTreeMap<int, dynamic> orderedContentMap =
                snapshot.data[0];
            String description = '';
            description = snapshot.data[1];
            return CustomScrollView(
              slivers: [
                getBackButtonSliverAppBar(context, 'QR Code'),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      if (description != '')
                        Container(
                          width: double.maxFinite,
                          decoration: const BoxDecoration(
                            color: Color.fromRGBO(248, 248, 248, 1),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Description',
                                style: setTextStyle(18, FontWeight.w600),
                              ),
                              Text(
                                description,
                                style: setTextStyle(13, FontWeight.w400)
                                    .copyWith(fontStyle: FontStyle.italic),
                                maxLines: 5,
                                overflow: TextOverflow.ellipsis,
                              )
                            ],
                          ),
                        ),
                      const SizedBox(height: 20),
                      orderedContentMap.isNotEmpty
                          ? Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                padding: const EdgeInsets.all(0),
                                itemCount: orderedContentMap.length,
                                itemBuilder: (context, index) {
                                  return (orderedContentMap[index + 1] != null)
                                      ? getContentItemWidget(
                                          orderedContentMap[index + 1])
                                      : const SizedBox.shrink();
                                },
                              ),
                            )
                          : Text(
                              'No content found!',
                              style: setTextStyle(18, FontWeight.w600),
                            ),
                    ],
                  ),
                )
              ],
            );
          }
        },
      ),
    );
  }

  getContentItemWidget(contentItem) {
    if (contentItem['type'] != null) {
      switch (contentItem['type']) {
        case 'Course':
          Widget courseWidget;
          if (contentItem['courseId'] == null ||
              getGradeName(contentItem['courseId']['classId']) == '') {
            courseWidget = const SizedBox.shrink();
          } else {
            courseWidget = Column(
              children: [
                GestureDetector(
                  onTap: courseIds.contains(contentItem['courseId']['_id'])
                      ? () {
                          // debugPrint('on tap// ${contentItem['courseId']}');
                          contentItem['courseId']['classId'] = {
                            "_id": contentItem['courseId']['classId'],
                            "name":
                                getGradeName(contentItem['courseId']['classId'])
                          };
                          contentItem['courseId']['subjectId'] = {
                            "_id": contentItem['courseId']['subjectId'],
                            "name": getSubjectName(
                                contentItem['courseId']['subjectId']),
                            "subjectCode": getSubjectCode(
                                contentItem['courseId']['subjectId']),
                            "colorCode": getSubjectBgColorCode(
                                contentItem['courseId']['subjectId'])
                          };
                          // debugPrint('on tap// ${contentItem['courseId']}');
                          CourseModel courseDetails =
                              CourseModel.fromJson(contentItem['courseId']);
                          nextScreen(
                            context,
                            CourseDetails(
                              courseDetails,
                              getCategoryWidget(
                                  contentItem['courseId']['courseCategoryId']),
                              getCurrentCategory(
                                  contentItem['courseId']['courseCategoryId']),
                            ),
                          );
                          contentItem['courseId']['classId'] =
                              contentItem['courseId']['classId']['_id'];
                          contentItem['courseId']['subjectId'] =
                              contentItem['courseId']['subjectId']['_id'];
                          // debugPrint('on tap// ${contentItem['courseId']}');
                        }
                      : () {
                          showSnackbar(
                              context, 'You do not have access to this course!',
                              duration: 1);
                        },
                  child: Card(
                    surfaceTintColor: Colors.white,
                    color: Colors.white,
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                              flex: 4,
                              child: contentItem['courseId']['fileName'] != null
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.network(
                                        Constants.capricsUploadsAPI +
                                            contentItem['courseId']['fileName'],
                                        fit: BoxFit.cover,
                                        height: 100,
                                      ),
                                    )
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.asset(
                                        'assets/qrImages/courseName.png',
                                        fit: BoxFit.cover,
                                        height: 100,
                                      ),
                                    )),
                          Expanded(
                            flex: 7,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            contentItem['courseId']['name'],
                                            style: setTextStyle(
                                                16, FontWeight.w500),
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            SvgPicture.asset(
                                              'assets/icons/duration.svg',
                                              height: 15,
                                            ),
                                            const SizedBox(
                                              width: 4,
                                            ),
                                            Text(
                                                '${contentItem['courseId']['durationValue']} ${contentItem['courseId']['durationUnit']}',
                                                style: setTextStyle(
                                                    11, FontWeight.w400)),
                                          ],
                                        ),
                                      ]),
                                  const SizedBox(height: 5),
                                  getCategoryWidget(contentItem['courseId']
                                      ['courseCategoryId']),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      if (contentItem['contentId'] != null)
                                        getGradeName(contentItem['contentId']
                                                    ['classId'])
                                                .isEmpty
                                            ? const SizedBox.shrink()
                                            : Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(26),
                                                  color:
                                                      appColorYellow, //const Color.fromRGBO(141, 205, 251, 1)
                                                ),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8,
                                                        vertical: 2),
                                                child: Text(
                                                  getGradeName(
                                                      contentItem['courseId']
                                                          ['classId']),
                                                  style: setTextStyle(
                                                      10, FontWeight.w500),
                                                ),
                                              ),
                                      const SizedBox(width: 10),
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(26),
                                          color: getColorFromHexString(
                                              getSubjectBgColorCode(
                                                  contentItem['courseId']
                                                      ['subjectId'])),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 2),
                                        child: Text(
                                          getSubjectName(contentItem['courseId']
                                              ['subjectId']),
                                          style:
                                              setTextStyle(10, FontWeight.w500),
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
              ],
            );
          }
          return courseWidget;
        case 'Content':
          Widget contentWidget;
          if (contentItem['contentId'] == null) {
            contentWidget = const SizedBox.shrink();
          } else {
            contentWidget = Column(
              children: [
                GestureDetector(
                  onTap: () async {
                    switch (contentItem['contentId']['contentType']) {
                      case 'Audio':
                        showModalBottomSheet(
                            useSafeArea: true,
                            context: context,
                            isScrollControlled: true,
                            builder: (context) =>
                                StatefulBuilder(builder: (context, setState) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 20),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        if (contentItem['contentId']['title'] !=
                                            null)
                                          Text(
                                            contentItem['contentId']['title'] ??
                                                '',
                                            style: setTextStyle(
                                                16, FontWeight.w600),
                                          ),
                                        const SizedBox(height: 20),
                                        Text(
                                          contentItem['contentId']
                                                  ['description'] ??
                                              '',
                                          style:
                                              setTextStyle(16, FontWeight.w500),
                                        ),
                                        if (contentItem['contentId']
                                                ['description']
                                            .toString()
                                            .isNotEmpty)
                                          const SizedBox(height: 20),
                                        Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                                padding:
                                                    const EdgeInsets.all(8),
                                                decoration: BoxDecoration(
                                                    color: Colors.grey
                                                        .withOpacity(0.7),
                                                    borderRadius:
                                                        const BorderRadius.all(
                                                            Radius.circular(
                                                                16))),
                                                child: Column(
                                                  children: [
                                                    ControlButtons(
                                                      sourceUrl: contentItem[
                                                              'contentId']
                                                          ['contentUrl'],
                                                    )
                                                  ],
                                                )))
                                      ],
                                    ),
                                  );
                                }));
                        break;
                      case 'Document':
                        var uri = Uri.parse(Constants.capricsUploadsAPI +
                            contentItem['contentId']['document']['fileName']);
                        await launchUrl(uri).onError((error, stackTrace) {
                          showSnackbar(context, 'Url Not Found!', duration: 1);
                          return false;
                        });
                        break;
                      // case 'Video' :
                      //   await launchUrl(Uri.parse(contentItem['contentId']['contentUrl']));
                      //   break;
                      // case 'Video':
                      //   break;
                      // case 'Audio':
                      //   break;
                      // case 'H5P':
                      //
                      //   break;
                      default:
                        nextScreen(
                            context, QRContent(qrContentItem: contentItem));
                    }
                  },
                  child: Card(
                    surfaceTintColor: Colors.white,
                    color: Colors.white,
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(
                              flex: 4,
                              child: (contentItem['contentId']['thumbnail'] !=
                                      null)
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.network(
                                        contentItem['contentId']['thumbnail']
                                                    ['fileName']
                                                .contains('s3')
                                            ? contentItem['contentId']
                                                ['thumbnail']['fileName']
                                            : Constants.capricsUploadsAPI +
                                                contentItem['contentId']
                                                    ['thumbnail']['fileName'],
                                        fit: BoxFit.cover,
                                        height: 100,
                                      ),
                                    )
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.asset(
                                        'assets/qrImages/contentName.png',
                                        fit: BoxFit.cover,
                                        height: 100,
                                      ),
                                    )),
                          Expanded(
                            flex: 7,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    contentItem['contentId']['title'] ?? '',
                                    style: setTextStyle(16, FontWeight.w500),
                                  ),
                                  Text(
                                    contentItem['contentId']['contentType'] ??
                                        '',
                                    style: setTextStyle(12, FontWeight.w400),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Row(
                                    children: [
                                      getGradeName(contentItem['contentId']
                                                  ['classId'])
                                              .isEmpty
                                          ? const SizedBox.shrink()
                                          : Flexible(
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Flexible(
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(26),
                                                        color:
                                                            appColorYellow, //const Color.fromRGBO(141, 205, 251, 1)
                                                      ),
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 8,
                                                          vertical: 2),
                                                      child: Text(
                                                        getGradeName(
                                                            contentItem[
                                                                    'contentId']
                                                                ['classId']),
                                                        style: setTextStyle(10,
                                                            FontWeight.w500),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                ],
                                              ),
                                            ),
                                      Flexible(
                                        child: Container(
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(26),
                                              color: getColorFromHexString(
                                                  getSubjectBgColorCode(
                                                      contentItem['contentId']
                                                          ['subjectId'][0]))),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 2),
                                          child: Text(
                                            getSubjectName(
                                                contentItem['contentId']
                                                    ['subjectId'][0]),
                                            style: setTextStyle(
                                                10, FontWeight.w500),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
              ],
            );
          }
          return contentWidget;
        case 'Link':
          Widget linkWidget;
          if (contentItem['link'] == null) {
            linkWidget = const SizedBox.shrink();
          } else {
            linkWidget = Column(
              children: [
                GestureDetector(
                  onTap: () async {
                    // var uri = Uri.parse('https://www.africau.edu/images/default/sample.pdf');
                    var uri = Uri.parse(
                        Constants.capricsUploadsAPI + contentItem['link']);
                    await launchUrl(uri).onError((error, stackTrace) {
                      showSnackbar(context, 'Url Not Found!', duration: 1);
                      return false;
                    });
                  },
                  child: Card(
                    surfaceTintColor: Colors.white,
                    color: Colors.white,
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Flexible(
                              flex: 4,
                              child:
                                  Image.asset('assets/qrImages/viewLink.png')),
                          Expanded(
                            flex: 7,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'View Link',
                                    style: setTextStyle(16, FontWeight.w500),
                                  ),
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  // Row(
                                  //   children: [
                                  //     Container(
                                  //       decoration: BoxDecoration(
                                  //         borderRadius: BorderRadius.circular(26),
                                  //         color:
                                  //         appColorYellow, //const Color.fromRGBO(141, 205, 251, 1)
                                  //       ),
                                  //       padding: const EdgeInsets.symmetric(
                                  //           horizontal: 8, vertical: 2),
                                  //       child: Text(
                                  //         'Grade 1',
                                  //         style: setTextStyle(10, FontWeight.w500),
                                  //       ),
                                  //     ),
                                  //     const SizedBox(width: 10),
                                  //     Container(
                                  //       decoration: BoxDecoration(
                                  //         borderRadius: BorderRadius.circular(26),
                                  //         color: const Color.fromRGBO(141, 205, 251,
                                  //             1), //const Color.fromRGBO(141, 205, 251, 1)
                                  //       ),
                                  //       padding: const EdgeInsets.symmetric(
                                  //           horizontal: 8, vertical: 2),
                                  //       child: Text(
                                  //         'English',
                                  //         style: setTextStyle(10, FontWeight.w500),
                                  //       ),
                                  //     ),
                                  //   ],
                                  // )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
              ],
            );
          }
          return linkWidget;
      }
    } else {
      return const SizedBox.shrink();
    }
  }
}
