// import 'package:caprics/colors/colors.dart';
// import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
// import 'package:caprics/widgets/text_style_widgets.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:syncfusion_flutter_sliders/sliders.dart';

// import '../../services/nurtureLab/assignedCourses/updateProgress/create_staff_progress.dart';
// import '../../services/nurtureLab/assignedCourses/updateProgress/delete_staff_progress.dart';

// // List classes = [
// //   ['Class 1 A', false],
// //   ['Class 1 B', false],
// //   ['Class 3 C', false],
// // ];
// RangeValues values = const RangeValues(0, 120);
// SfRangeValues value = const SfRangeValues(0, 100);

// showClassCompletionBottomSheet(
//   context,
//   List classes,
//   String subtopicId,
// ) {
//   RangeLabels labels = RangeLabels(
//       '${values.start.toInt().toString()} students',
//       '${values.end.toInt().toString()} students');
//   showModalBottomSheet(
//     context: context,
//     // isDismissible: false,
//     isScrollControlled: true,
//     builder: (context) => StatefulBuilder(
//       builder: (context, setState) {
//         return SizedBox(
//           width: double.maxFinite,
//           child: Stack(
//             clipBehavior: Clip.none,
//             children: [
//               Positioned(
//                 top: -35,
//                 right: 15,
//                 child: InkWell(
//                   onTap: () {
//                     Navigator.pop(context);
//                   },
//                   child: const Icon(
//                     Icons.close,
//                     size: 35,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//               Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 15),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 10),
//                             child: IconButton(
//                               onPressed: () {
//                                 Navigator.pop(context);
//                               },
//                               icon: SvgPicture.asset(
//                                 'assets/icons/backArrow.svg',
//                                 height: 18,
//                               ),
//                             ),
//                           ),
//                           Text(
//                             'Class Completed',
//                             style: setTextStyle(20, FontWeight.w600),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   const Divider(),
//                   Padding(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         for (int i = 0; i < classes.length; i++)
//                           Row(
//                             children: [
//                               Checkbox(
//                                   value: classes[i][1],
//                                   activeColor: appColorYellow,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(5),
//                                   ),
//                                   materialTapTargetSize:
//                                       MaterialTapTargetSize.shrinkWrap,
//                                   visualDensity:
//                                       const VisualDensity(horizontal: -4.0),
//                                   onChanged: (val) {
//                                     setState(() {
//                                       classes[i][1] = val!;
//                                     });
//                                   }),
//                               const SizedBox(
//                                 width: 10,
//                               ),
//                               Text(
//                                 classes[i][0],
//                                 style: setTextStyle(17, FontWeight.w400),
//                               )
//                             ],
//                           )
//                       ],
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 30,
//                   ),
//                   bottomSheetsButton(context, 'Save', () async {
//                     for (int i = 0; i < classes.length; i++) {
//                       if (classes[i][1]) {
//                         await createStaffProgress(
//                             classes[i][2], null, null, subtopicId, "completed");
//                       } else {
//                         await deleteStaffProgress(
//                             classes[i][2], null, null, subtopicId);
//                       }
//                     }
//                     Navigator.pop(context, classes);
//                   }),
//                   const SizedBox(
//                     height: 20,
//                   ),
//                 ],
//               )
//             ],
//           ),
//         );
//       },
//     ),
//   );
// }
