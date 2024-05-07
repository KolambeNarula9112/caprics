/// /// /// /// /// /// NOT IN USE /// /// /// /// ///

// import 'dart:convert';
// import 'package:caprics/colors/colors.dart';
// import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
// import 'package:caprics/models/courseModels/course.dart';
// import 'package:caprics/models/lessonPlanModel/content_model.dart';
// import 'package:caprics/models/lessonPlanModel/domain_model.dart';
// import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
// import 'package:caprics/services/nurtureLab/get_course_details.dart';
// import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
// import 'package:caprics/utility/constants.dart';
// import 'package:caprics/widgets/mediaPlayers/video_player_view.dart';
// import 'package:caprics/widgets/text_style_widgets.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_highlighter/flutter_highlighter.dart';
// import 'package:flutter_highlighter/themes/github.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
// import 'package:html_unescape/html_unescape.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:video_player/video_player.dart';
// import 'package:caprics/models/course_details_model.dart';
// import 'package:caprics/models/gradeModels/grade.dart';
// import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/create_staff_progress.dart';
// import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/delete_staff_progress.dart';
// import 'package:caprics/services/nurtureLab/assignedCourses/updateProgress/get_staff_progress.dart';
// import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
//
// class LessonPlan extends StatefulWidget {
//   String subjectColor, currentBranchId, subtopicId;
//   CourseModel course;
//   List<PageModel> page;
//   Function callbackFunction;
//   LessonPlan(this.subjectColor, this.course, this.currentBranchId,
//       this.subtopicId, this.page, this.callbackFunction,
//       {super.key});
//
//   @override
//   State<LessonPlan> createState() => _LessonPlanState();
// }
//
// class _LessonPlanState extends State<LessonPlan> {
//   List<DomainModel> allDomains = [];
//   List<TaxanomyModel> allTaxanomy = [];
//   Map<String, ContentIdModel> gotContents = {};
//   bool domainFetched = false, taxanomyFetched = false;
//   List<Map<GradeModel, CompleteStatus>> gradesList = [];
//
//   @override
//   void initState() {
//     super.initState();
//     // print("SUBTOPIC ID : ${widget.page}");
//     getDomains().then((data) {
//       allDomains = data;
//       domainFetched = true;
//       if (mounted) {
//         setState(() {});
//       }
//     });
//     getTaxanomies().then((data) {
//       allTaxanomy = data;
//       taxanomyFetched = true;
//       if (mounted) {
//         setState(() {});
//       }
//     });
//     getContents();
//     getGradesAndProgress();
//   }
//
//   getGradesAndProgress() async {
//     await getGrades().then((value) async {
//       // gradesList = value;
//       gradesList = [];
//       await getStaffProgress().then((val) {
//         // print("staff progress $val ");
//         // print("subtopic ${widget.subtopicId} ");
//         for (int j = 0; j < value.length; j++) {
//           Map<GradeModel, CompleteStatus> map = {value[j]: CompleteStatus.none};
//           for (int i = 0; i < val.length; i++) {
//             if (val[i]['subtopicId'] == widget.subtopicId &&
//                 val[i]['sectionId'] == value[j].id) {
//               // print(val[i]);
//               map[value[j]] = val[i]['completeStatus'] == 'skip'
//                   ? CompleteStatus.skip
//                   : CompleteStatus.complete;
//               break;
//             }
//           }
//           gradesList.add(map);
//         }
//       });
//     });
//     // debugPrint('here in get staff: $gradesList');
//   }
//
//   getContents() async {
//     // debugPrint('get contents');
//     for (int i = 0; i < widget.page.length; i++) {
//       // debugPrint('Content ID: ${widget.page[i].contentId}');
//       if (widget.page[i].contentId.isNotEmpty) {
//         ContentIdModel con = await getContent(widget.page[i].contentId);
//         gotContents[widget.page[i].contentId] = con;
//       }
//     }
//   }
//
//   Widget getTable(PageModel page) {
//     List table = jsonDecode(page.content)['table'];
//     return Table(
//       border: TableBorder.all(),
//       children: [
//         for (int i = 0; i < table.length; i++)
//           TableRow(
//               decoration: BoxDecoration(
//                 color: i == 0 ? appColorYellow : Colors.transparent,
//               ),
//               children: [
//                 for (int j = 0; j < table[i].length; j++)
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Text(
//                       table[i][j],
//                       style: TextStyle(
//                           fontSize: i == 0 ? 14 : 12,
//                           fontWeight:
//                               i == 0 ? FontWeight.bold : FontWeight.normal),
//                     ),
//                   )
//               ])
//       ],
//     );
//   }
//
//   Widget getDomain(PageModel domain) {
//     DomainModel? dom;
//     for (int i = 0; i < allDomains.length; i++) {
//       if (allDomains[i].id == jsonDecode(domain.content)['domainId']) {
//         dom = allDomains[i];
//       }
//     }
//     if (dom != null) {
//       return Row(
//         children: [
//           Container(
//             height: 40,
//             width: 40,
//             decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: getColorFromHexString(dom.colorCode),
//                 image: DecorationImage(
//                     image: NetworkImage(
//                         Constants.capricsUploadsAPI + dom.fileName),
//                     fit: BoxFit.fitHeight)),
//             padding: const EdgeInsets.all(5),
//           ),
//           // const VerticalDivider(),
//           const SizedBox(width: 8),
//           Container(
//               decoration: const BoxDecoration(
//                 image: DecorationImage(
//                   image: AssetImage('assets/images/domain_underline_black.png'),
//                   // Svg('assets/images/domain_underline_black.svg', color: Colors.red),
//                   alignment: AlignmentDirectional.bottomCenter,
//                   fit: BoxFit.fitWidth,
//                   // colorFilter: ColorFilter.mode(Colors.red, BlendMode.color)
//                 ),
//               ),
//               child: Text(dom.name,
//                   style: const TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w400,
//                       color: Colors.black,
//                       fontFamily: 'Poppins',
//                       height: 2.2))),
//           // Column(
//           //   crossAxisAlignment: CrossAxisAlignment.start,
//           //   children: [
//           //     Text(
//           //       dom.name,
//           //       key: textKeys[length - 1],
//           //       // style : const TextStyle(
//           //       //     fontSize: 15,
//           //       //     fontWeight: FontWeight.w400,
//           //       //     color: Colors.black,
//           //       //     fontFamily: 'Poppins'
//           //       // )),
//           //       style: setTextStyle(15, FontWeight.w400, Colors.black),
//           //     ),
//           //     Image.asset('assets/images/domain_underline_black.png',
//           //         color: Colors.amber,)// getColorFromHexString(widget.subjectColor))
//           //     // SvgPicture.asset(
//           //     //   'assets/images/domain_underline_black.svg',
//           //     //   color: getColorFromHexString(widget.subjectColor),
//           //     //   height: 6,
//           //     //   // width: getTextWidth(context),
//           //     //   // color: getColorFromHexString(widget.subjectColor),
//           //     // )
//           //   ],
//           // ),
//           // const Expanded(child: SizedBox())
//         ],
//       );
//     } else {
//       getContents();
//       return const CircularProgressIndicator();
//     }
//   }
//
//   Widget getParagraph(PageModel page) {
//     TaxanomyModel? tax;
//     Map<String, dynamic>? map = jsonDecode(page.content);
//     if (map != null && map.containsKey('taxonomyId')) {
//       for (int i = 0; i < allTaxanomy.length; i++) {
//         if (allTaxanomy[i].id == jsonDecode(page.content)['taxonomyId']) {
//           tax = allTaxanomy[i];
//         }
//       }
//     }
//
//     Widget contentWidget = Text(page.type);
//
//     switch (page.type) {
//       case "html":
//         {
//           contentWidget = HtmlWidget(
//             HtmlUnescape().convert(jsonDecode(page.content)['html']),
//           );
//           break;
//         }
//       case "paragraph":
//         {
//           contentWidget = Text(
//             jsonDecode(page.content)['textContent'],
//             style: setTextStyle(12, FontWeight.w400),
//             softWrap: true,
//             textAlign: TextAlign.justify,
//             // maxLines: 4,
//           );
//           break;
//         }
//       case "table":
//         {
//           contentWidget = getTable(page);
//           break;
//         }
//       case "quote":
//         {
//           contentWidget = Text(
//             "\"${jsonDecode(page.content)['textContent']}\"",
//             style: setTextStyle(
//               12,
//               FontWeight.w600,
//             ).copyWith(fontStyle: FontStyle.italic),
//             softWrap: true,
//             textAlign: TextAlign.justify,
//             // maxLines: 4,
//           );
//           break;
//         }
//       case "code":
//         {
//           contentWidget = HighlightView(
//             jsonDecode(page.content)['code'],
//             language: 'js',
//             theme: githubTheme,
//             padding: const EdgeInsets.all(12),
//             textStyle: const TextStyle(
//               fontFamily: 'My awesome monospace font',
//               fontSize: 16,
//             ),
//           );
//           break;
//         }
//       case "image":
//         {
//           contentWidget = Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Align(
//                   alignment: Alignment.center,
//                   child: Image.network(
//                     Constants.capricsUploadsAPI +
//                         jsonDecode(page.content)['image'],
//                     fit: BoxFit.fill,
//                     height: 150,
//                   )),
//               const SizedBox(
//                 height: 20,
//               ),
//               Text(
//                 jsonDecode(page.content)['caption'],
//                 style: setTextStyle(15, FontWeight.w500),
//               )
//             ],
//           );
//           break;
//         }
//       case "audio":
//         {
//           final player = AudioPlayer();
//           contentWidget = InkWell(
//             onTap: () async {
//               await player.setAudioSource(AudioSource.uri(Uri.parse(
//                   Constants.capricsUploadsAPI +
//                       jsonDecode(page.content)['file'])));
//             },
//             child: Align(
//                 alignment: Alignment.center,
//                 child: Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                         color: Colors.grey.withOpacity(0.7),
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(16))),
//                     child: Column(
//                       children: [ControlButtons(player)],
//                     ))),
//           );
//           break;
//         }
//       case "video":
//         {
//           // debugPrint('### ${Constants.capricsUploadsAPI}${jsonDecode(page.content)['file']}');
//           contentWidget = VideoPlayerView(
//             aspectRatio: ,
//             url:
//                 '${Constants.capricsUploadsAPI}${jsonDecode(page.content)['file']}',
//             dataSourceType: DataSourceType.network,
//           );
//           // if (page.contentId.isNotEmpty &&
//           //     gotContents[page.contentId] != null) {
//           //   // getContentValues(page.contentId).then((data) {
//           //   contentWidget = Align(
//           //     alignment: Alignment.center,
//           //     child: Stack(
//           //       children: [
//           //         Opacity(
//           //           opacity: 0.7,
//           //           child: Image.network(
//           //             Constants.capricsUploadsAPI +
//           //                 gotContents[page.contentId]!.thumbnail,
//           //           ),
//           //         ),
//           //         Center(
//           //           child: IconButton(
//           //             icon: const Icon(
//           //               Icons.play_arrow,
//           //               size: 32,
//           //             ),
//           //             onPressed: () {},
//           //           ),
//           //         )
//           //       ],
//           //     ),
//           //   );
//           //   // });
//           // }
//           // else {
//           //   getContents();
//           //   contentWidget = const CircularProgressIndicator();
//           // }
//           break;
//         }
//       case "orderedlist":
//         {
//           List list = jsonDecode(page.content)['list'];
//           contentWidget = Column(
//             children: [
//               for (int m = 0; m < list.length; m++)
//                 Row(
//                   children: [
//                     Text(
//                       "${m + 1}. ",
//                       style: const TextStyle(
//                           fontSize: 16, fontWeight: FontWeight.w600),
//                     ),
//                     const SizedBox(
//                       width: 5,
//                     ),
//                     Flexible(child: Text(list[m]))
//                   ],
//                 )
//             ],
//           );
//           break;
//         }
//       case "unorderedlist":
//         {
//           List list = jsonDecode(page.content)['list'];
//           contentWidget = Column(
//             children: [
//               for (int m = 0; m < list.length; m++)
//                 Row(
//                   children: [
//                     const Text(
//                       "\u2022 ",
//                       style:
//                           TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                     ),
//                     const SizedBox(
//                       width: 5,
//                     ),
//                     Flexible(child: Text(list[m]))
//                   ],
//                 )
//             ],
//           );
//           break;
//         }
//       case "link":
//         {
//           contentWidget = InkWell(
//             onTap: () {
//               launchUrl(Uri.parse(jsonDecode(page.content)['linkText']));
//             },
//             child: Text(
//               jsonDecode(page.content)['label'],
//               style: const TextStyle(decoration: TextDecoration.underline),
//             ),
//           );
//           break;
//         }
//       case "file":
//         {
//           contentWidget = InkWell(
//             onTap: () {
//               launchUrl(Uri.parse(jsonDecode(page.content)['file']),
//                   mode: LaunchMode.externalApplication);
//             },
//             child: Text(
//               jsonDecode(page.content)['file'],
//               style: const TextStyle(decoration: TextDecoration.underline),
//             ),
//           );
//           break;
//         }
//       case "document":
//         {
//           if (page.contentId.isNotEmpty &&
//               gotContents[page.contentId] != null) {
//             contentWidget = InkWell(
//               onTap: () {
//                 // print(gotContents[page.contentId]!.contentUrl);
//               },
//               child: Align(
//                 alignment: Alignment.center,
//                 child: Column(
//                   children: [
//                     Stack(
//                       children: [
//                         Opacity(
//                           opacity: 0.7,
//                           child: Image.network(
//                             Constants.capricsUploadsAPI +
//                                 gotContents[page.contentId]!.thumbnail,
//                           ),
//                         ),
//                       ],
//                     ),
//                     Text(
//                       gotContents[page.contentId]!.title,
//                       style:
//                           const TextStyle(decoration: TextDecoration.underline),
//                     ),
//                     Text(
//                       gotContents[page.contentId]!.description,
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           } else {
//             contentWidget = InkWell(
//               onTap: () {
//                 launchUrl(
//                     Uri.parse(Constants.capricsUploadsAPI +
//                         jsonDecode(page.content)['file']),
//                     mode: LaunchMode.externalApplication);
//               },
//               child: Text(
//                 jsonDecode(page.content)['file'],
//                 style: const TextStyle(decoration: TextDecoration.underline),
//               ),
//             );
//           }
//
//           break;
//         }
//     }
//     return Padding(
//       padding: const EdgeInsets.only(left: 8),
//       child: Container(
//         decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(4),
//             boxShadow: [
//               BoxShadow(
//                   color: Colors.grey.withOpacity(0.3),
//                   offset: const Offset(1.0, 0),
//                   blurRadius: 10,
//                   spreadRadius: 1)
//             ]),
//         child: Stack(
//           clipBehavior: Clip.none,
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(4),
//               child: Row(
//                 children: [
//                   Flexible(
//                     child: Container(
//                       decoration: BoxDecoration(
//                           // borderRadius: const BorderRadius.only(
//                           //     topLeft: Radius.circular(100),
//                           //     bottomLeft: Radius.circular(100)),
//                           border: Border(
//                               left: BorderSide(
//                                   color: tax == null
//                                       ? appColorYellow
//                                       : getColorFromHexString(tax.colorCode),
//                                   width: 4))),
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 20),
//                         child: contentWidget,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             if (tax != null)
//               Positioned(
//                 top: -15,
//                 right: 0,
//                 child: Stack(
//                   alignment: Alignment.centerRight,
//                   clipBehavior: Clip.none,
//                   children: [
//                     Row(
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(
//                               color: getColorFromHexString(tax.colorCode),
//                               shape: BoxShape.circle),
//                           padding: const EdgeInsets.all(6),
//                           child: tax.fileName
//                                       .substring(tax.fileName.length - 3)
//                                       .toLowerCase() ==
//                                   'svg'
//                               ? ImageIcon(
//                                   NetworkImage(Constants.capricsUploadsAPI +
//                                       tax.fileName),
//                                   size: 22,
//                                   // color: Colors.white,
//                                 )
//                               : Image.network(
//                                   Constants.capricsUploadsAPI + tax.fileName,
//                                   height: 22,
//                                   width: 22,
//                                   // color: Colors.white,
//                                 ),
//                         ),
//                         Container(
//                           decoration: BoxDecoration(
//                               color: getColorFromHexString(tax.colorCode),
//                               borderRadius: const BorderRadius.only(
//                                   topRight: Radius.circular(6))),
//                           alignment: AlignmentDirectional.centerEnd,
//                           padding: const EdgeInsets.all(4),
//                           child: Text(
//                             tax.name,
//                             style: setTextStyle(
//                                 11.5, FontWeight.w400, Colors.white),
//                           ),
//                         ),
//                       ],
//                     ),
//                     Container(
//                       decoration: BoxDecoration(
//                           color: getColorFromHexString(tax.colorCode),
//                           borderRadius: const BorderRadius.only(
//                               topRight: Radius.circular(6))),
//                       alignment: AlignmentDirectional.centerEnd,
//                       padding: const EdgeInsets.only(
//                           top: 4, bottom: 4, right: 4, left: 9),
//                       child: Text(
//                         tax.name,
//                         style:
//                             setTextStyle(11.5, FontWeight.w400, Colors.white),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget getPageWidget(PageModel page) {
//     switch (page.type) {
//       case "domain":
//         return getDomain(page);
//       case "table":
//       case "html":
//       case "paragraph":
//       case "quote":
//       case "code":
//       case "image":
//       case "audio":
//       case "video":
//       case "orderedlist":
//       case "unorderedlist":
//       case "link":
//       case "file":
//       case "document":
//         return getParagraph(page);
//       case "heading1":
//         return Text(
//           jsonDecode(page.content)['text'],
//           style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         );
//
//       case "heading2":
//         return Text(
//           jsonDecode(page.content)['text'],
//           style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
//         );
//
//       case "heading3":
//         return Text(
//           jsonDecode(page.content)['text'],
//           style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
//         );
//       case "divider":
//         return const Divider();
//     }
//     return Text(page.type);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           for (int i = 0; i < widget.page.length; i++)
//             Column(
//               children: [
//                 const SizedBox(
//                   height: 20,
//                 ),
//                 getPageWidget(widget.page[i])
//               ],
//             ),
//           const SizedBox(height: 10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Expanded(
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.white,
//                     surfaceTintColor: Colors.white,
//                     side: BorderSide(color: appColorYellow),
//                     // minimumSize: Size(
//                     //     (MediaQuery.of(context).size.width - 55) / 2, 50)
//                   ),
//                   onPressed: () async {
//                     List filteredList = [];
//                     for (int ind = 0; ind < gradesList.length; ind++) {
//                       if (gradesList[ind].keys.first.gradeId ==
//                           widget.course.gradeId.id) {
//                         filteredList.add([
//                           gradesList[ind].keys.first.sectionName,
//                           gradesList[ind][gradesList[ind].keys.first] ==
//                               CompleteStatus.Skip,
//                           gradesList[ind].keys.first.id,
//                           getCompletionStatus(
//                               gradesList[ind][gradesList[ind].keys.first]),
//                         ]);
//                       }
//                     }
//                     // debugPrint('1. filteredList $filteredList');
//                     showSkipReasonBottomSheet(context, filteredList);
//                   },
//                   child: Text(
//                     'Skip',
//                     style: setTextStyle(15, FontWeight.w600, appColorYellow),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 15),
//               ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: appColorYellow,
//                 ),
//                 onPressed: () {
//                   List filteredList = [];
//                   for (int ind = 0; ind < gradesList.length; ind++) {
//                     if (gradesList[ind].keys.first.gradeId ==
//                         widget.course.gradeId.id) {
//                       filteredList.add([
//                         gradesList[ind].keys.first.sectionName,
//                         gradesList[ind][gradesList[ind].keys.first] ==
//                             CompleteStatus.Complete,
//                         gradesList[ind].keys.first.id,
//                         getCompletionStatus(
//                             gradesList[ind][gradesList[ind].keys.first]),
//                       ]);
//                     }
//                   }
//                   debugPrint('ffffilteredList $filteredList');
//                   showClassCompletionBottomSheet(context, filteredList);
//                 },
//                 child: Text(
//                   'Mark as complete ',
//                   style: setTextStyle(15, FontWeight.w600),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 30),
//         ],
//       ),
//     );
//   }
//
//   showSkipReasonBottomSheet(context, List classes) {
//     bool isSaving = false;
//     showModalBottomSheet(
//         context: context,
//         isScrollControlled: true,
//         builder: (context) => StatefulBuilder(
//               builder: (context, setState) {
//                 return SizedBox(
//                   width: double.maxFinite,
//                   child: Stack(
//                     clipBehavior: Clip.none,
//                     children: [
//                       Positioned(
//                         top: -35,
//                         right: 15,
//                         child: InkWell(
//                           onTap: () {
//                             Navigator.pop(context);
//                           },
//                           child: const Icon(
//                             Icons.close,
//                             size: 35,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(35.0),
//                         child: Column(
//                           mainAxisSize: MainAxisSize.min,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Why Do you want to Skip this course ?',
//                               textAlign: TextAlign.center,
//                               style: setTextStyle(18, FontWeight.w600),
//                             ),
//                             const SizedBox(height: 15),
//                             TextFormField(
//                               decoration:
//                                   bottomSheetTextInputDecoration.copyWith(
//                                 hintText: 'Give reason here.',
//                                 hintStyle: setTextStyle(
//                                   16,
//                                   FontWeight.w400,
//                                   const Color.fromRGBO(21, 22, 23, 0.5),
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 20, vertical: 0),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   for (int i = 0; i < classes.length; i++)
//                                     Row(
//                                       children: [
//                                         Checkbox(
//                                             value: classes[i][1],
//                                             activeColor: appColorYellow,
//                                             shape: RoundedRectangleBorder(
//                                               borderRadius:
//                                                   BorderRadius.circular(5),
//                                             ),
//                                             materialTapTargetSize:
//                                                 MaterialTapTargetSize
//                                                     .shrinkWrap,
//                                             visualDensity: const VisualDensity(
//                                                 horizontal: -4.0),
//                                             onChanged: (val) {
//                                               setState(() {
//                                                 classes[i][1] = val!;
//                                               });
//                                             }),
//                                         const SizedBox(
//                                           width: 10,
//                                         ),
//                                         Text(
//                                           classes[i][0],
//                                           style:
//                                               setTextStyle(17, FontWeight.w400),
//                                         )
//                                       ],
//                                     )
//                                 ],
//                               ),
//                             ),
//                             const SizedBox(height: 35),
//                             bottomSheetsButton(
//                                 context,
//                                 isSaving ? 'Saving...' : 'Save',
//                                 isSaving
//                                     ? () {}
//                                     : () async {
//                                         setState(() {
//                                           isSaving = true;
//                                         });
//                                         for (int i = 0;
//                                             i < classes.length;
//                                             i++) {
//                                           if (classes[i][1]) {
//                                             await deleteStaffProgress(
//                                                 classes[i][2],
//                                                 null,
//                                                 null,
//                                                 widget.subtopicId);
//                                             await createStaffProgress(
//                                                 classes[i][2],
//                                                 null,
//                                                 null,
//                                                 widget.subtopicId,
//                                                 "skip");
//                                           } else if (classes[i][3] != 2) {
//                                             await deleteStaffProgress(
//                                                 classes[i][2],
//                                                 null,
//                                                 null,
//                                                 widget.subtopicId);
//                                           }
//                                         }
//                                         getGradesAndProgress();
//                                         widget.callbackFunction();
//                                         setState(() {
//                                           isSaving = false;
//                                         });
//                                         Navigator.of(context).pop();
//                                       }),
//                           ],
//                         ),
//                       )
//                     ],
//                   ),
//                 );
//               },
//             ));
//   }
//
//   showClassCompletionBottomSheet(context, List classes) {
//     bool isSaving = false;
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       builder: (context) => StatefulBuilder(
//         builder: (context, setState) {
//           return SizedBox(
//             width: double.maxFinite,
//             child: Stack(
//               clipBehavior: Clip.none,
//               children: [
//                 Positioned(
//                   top: -35,
//                   right: 15,
//                   child: InkWell(
//                     onTap: () {
//                       Navigator.pop(context);
//                     },
//                     child: const Icon(
//                       Icons.close,
//                       size: 35,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//                 Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const SizedBox(height: 15),
//                     Row(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 10),
//                           child: IconButton(
//                             onPressed: () {
//                               Navigator.pop(context);
//                             },
//                             icon: SvgPicture.asset(
//                               'assets/icons/backArrow.svg',
//                               height: 18,
//                             ),
//                           ),
//                         ),
//                         Text(
//                           'Classes Completed',
//                           style: setTextStyle(20, FontWeight.w600),
//                         ),
//                       ],
//                     ),
//                     const Divider(),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 20, vertical: 0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           for (int i = 0; i < classes.length; i++)
//                             Row(
//                               children: [
//                                 Checkbox(
//                                     value: classes[i][1],
//                                     activeColor: appColorYellow,
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(5),
//                                     ),
//                                     materialTapTargetSize:
//                                         MaterialTapTargetSize.shrinkWrap,
//                                     visualDensity:
//                                         const VisualDensity(horizontal: -4.0),
//                                     onChanged: (val) {
//                                       setState(() {
//                                         classes[i][1] = val!;
//                                       });
//                                     }),
//                                 const SizedBox(width: 10),
//                                 Text(
//                                   classes[i][0],
//                                   style: setTextStyle(17, FontWeight.w400),
//                                 )
//                               ],
//                             )
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 30),
//                     bottomSheetsButton(
//                         context,
//                         isSaving ? 'Saving...' : 'Save',
//                         isSaving
//                             ? () {}
//                             : () async {
//                                 // debugPrint('ffffilteredList $classes // ${widget.subtopicId}');
//                                 setState(() {
//                                   isSaving = true;
//                                 });
//                                 for (int i = 0; i < classes.length; i++) {
//                                   if (classes[i][1]) {
//                                     await deleteStaffProgress(classes[i][2],
//                                         null, null, widget.subtopicId);
//                                     await createStaffProgress(
//                                         classes[i][2],
//                                         null,
//                                         null,
//                                         widget.subtopicId,
//                                         "completed");
//                                   } else if (classes[i][3] != 1) {
//                                     await deleteStaffProgress(classes[i][2],
//                                         null, null, widget.subtopicId);
//                                   }
//                                 }
//                                 getGradesAndProgress();
//                                 widget.callbackFunction();
//                                 setState(() {
//                                   isSaving = false;
//                                 });
//                                 Navigator.pop(context, classes);
//                               }),
//                     const SizedBox(height: 20),
//                   ],
//                 )
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   getCompletionStatus(stat) {
//     int status = 0;
//     switch (stat) {
//       case CompleteStatus.None:
//         status = 0;
//         break;
//       case CompleteStatus.Skip:
//         status = 1;
//         break;
//       case CompleteStatus.Complete:
//         status = 2;
//     }
//     return status;
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//   }
// }
//
// class ControlButtons extends StatelessWidget {
//   final AudioPlayer player;
//
//   const ControlButtons(this.player, {Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         // Opens volume slider dialog
//         IconButton(
//           icon: const Icon(Icons.volume_up),
//           onPressed: () {
//             // showSliderDialog(
//             //   context: context,
//             //   title: "Adjust volume",
//             //   divisions: 10,
//             //   min: 0.0,
//             //   max: 1.0,
//             //   value: player.volume,
//             //   stream: player.volumeStream,
//             //   onChanged: player.setVolume,
//             // );
//           },
//         ),
//
//         /// This StreamBuilder rebuilds whenever the player state changes, which
//         /// includes the playing/paused state and also the
//         /// loading/buffering/ready state. Depending on the state we show the
//         /// appropriate button or loading indicator.
//         StreamBuilder<PlayerState>(
//           stream: player.playerStateStream,
//           builder: (context, snapshot) {
//             final playerState = snapshot.data;
//             final processingState = playerState?.processingState;
//             final playing = playerState?.playing;
//             if (processingState == ProcessingState.loading ||
//                 processingState == ProcessingState.buffering) {
//               return Container(
//                 margin: const EdgeInsets.all(8.0),
//                 width: 40,
//                 height: 40,
//                 child: const CircularProgressIndicator(),
//               );
//             } else if (playing != true) {
//               return IconButton(
//                 icon: const Icon(Icons.play_arrow),
//                 iconSize: 40,
//                 onPressed: player.play,
//               );
//             } else if (processingState != ProcessingState.completed) {
//               return IconButton(
//                 icon: const Icon(Icons.pause),
//                 iconSize: 40,
//                 onPressed: player.pause,
//               );
//             } else {
//               return IconButton(
//                 icon: const Icon(Icons.replay),
//                 iconSize: 40,
//                 onPressed: () => player.seek(Duration.zero),
//               );
//             }
//           },
//         ),
//         // Opens speed slider dialog
//         StreamBuilder<double>(
//           stream: player.speedStream,
//           builder: (context, snapshot) => IconButton(
//             icon: Text("${snapshot.data?.toStringAsFixed(1)}x",
//                 style: const TextStyle(fontWeight: FontWeight.bold)),
//             onPressed: () {
//               // showSliderDialog(
//               //   context: context,
//               //   title: "Adjust speed",
//               //   divisions: 10,
//               //   min: 0.5,
//               //   max: 1.5,
//               //   value: player.speed,
//               //   stream: player.speedStream,
//               //   onChanged: player.setSpeed,
//               // );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
