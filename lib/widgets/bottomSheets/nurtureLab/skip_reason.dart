// import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
// import 'package:caprics/widgets/text_style_widgets.dart';
// import 'package:flutter/material.dart';

// showSkipReasonBottomSheet(context) {
//   showModalBottomSheet(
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
//                 Padding(
//                   padding: const EdgeInsets.all(35.0),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text('Why Do you want to Skip this course ?',
//                         textAlign: TextAlign.center,
//                         style: setTextStyle(22, FontWeight.w600),
//                       ),
//                       const SizedBox(height: 15,),
//                       TextFormField(
//                         decoration: bottomSheetTextInputDecoration.copyWith(
//                           hintText: 'Lorem Ipsum',
//                           hintStyle: setTextStyle(16, FontWeight.w400, const Color.fromRGBO(21, 22, 23, 0.5),),
//                         ),
//                       ),
//                       const SizedBox(height: 35,),
//                       bottomSheetsButton(context, 'Save', () {}),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           );
//         },
//       )
//   );
// }