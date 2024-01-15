import 'dart:collection';

import 'package:caprics/colors/colors.dart';
import 'package:caprics/services/nurtureLab/get_qr_content.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class QRContent extends StatefulWidget {
  final String qrCodeId;
  const QRContent({required this.qrCodeId, super.key});

  @override
  State<QRContent> createState() => _QRContentState();
}

class _QRContentState extends State<QRContent> {
  late Future getQrContentFuture;

  @override
  void initState() {
    super.initState();
    getQrContentFuture = getQRContent(widget.qrCodeId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FutureBuilder(
        future: getQrContentFuture,
        builder: (context, snapshot) {
          if(snapshot.hasError || snapshot.data == 'error') {
            Navigator.pop(context);
            showSnackbar(context, 'Could not fetch content!');
            return const SizedBox.shrink();
          } else if(!snapshot.hasData) {
            return Center(child: CircularProgressIndicator(color: appColorYellow));
          } else {
            debugPrint('### ${snapshot.data}');
            var data = snapshot.data;
            final SplayTreeMap<int, dynamic> orderedContentMap = snapshot.data;
            // for(int i=0; i<data.length; i++) {
            //   orderedContentMap[data[i]['priorityOrder']] = data[i];
            // }
            debugPrint('orderedMap ${orderedContentMap.length} // ${orderedContentMap[1]}');
            return CustomScrollView(
              slivers: [
                getBackButtonSliverAppBar(context, 'QR Code'),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      Container(
                        width: double.maxFinite,
                        decoration: const BoxDecoration(
                          color: Color.fromRGBO(248, 248, 248, 1),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Description',
                              style: setTextStyle(18, FontWeight.w600),
                            ),
                            const Text(
                              'Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehicula donec vehicula placerat tortor. lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehicula donec vehicula placerat Read more...',
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  fontFamily: 'Poppins',
                                  fontStyle: FontStyle.italic
                              ),
                              maxLines: 5,
                              overflow: TextOverflow.ellipsis,
                            )
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(0),
                          itemCount: orderedContentMap.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                getContentItemWidget(orderedContentMap[index+1]),
                                const SizedBox(height: 10,),
                              ],
                            );

                          },
                        ),
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.symmetric(horizontal: 20),
                      //   child: Column(
                      //     children: [
                      //       Card(
                      //         surfaceTintColor: Colors.white,
                      //         color: Colors.white,
                      //         elevation: 4,
                      //         child: Padding(
                      //           padding: const EdgeInsets.all(10),
                      //           child: Row(
                      //             crossAxisAlignment: CrossAxisAlignment.start,
                      //             children: [
                      //               Expanded(
                      //                   flex: 4,
                      //                   child: Image.asset('assets/qrImages/courseName.png', fit: BoxFit.cover,)
                      //               ),
                      //               Expanded(
                      //                 flex: 7,
                      //                 child: Padding(
                      //                   padding: const EdgeInsets.only(left: 8),
                      //                   child: Column(
                      //                     crossAxisAlignment: CrossAxisAlignment.start,
                      //                     children: [
                      //                       Row(
                      //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //                           children: [
                      //                             Text(
                      //                               'Course Name',
                      //                               style: setTextStyle(16, FontWeight.w500),
                      //                             ),
                      //                             Row(
                      //                               children: [
                      //                                 SvgPicture.asset('assets/icons/duration.svg', height: 15,),
                      //                                 const SizedBox(width: 4,),
                      //                                 Text('20 min', style: setTextStyle(11, FontWeight.w400)),
                      //                               ],
                      //                             ),
                      //                           ]
                      //                       ),
                      //                       Container(
                      //                         decoration: BoxDecoration(
                      //                             borderRadius: BorderRadius.circular(40),
                      //                             color: const Color.fromRGBO(255, 231, 247, 1)
                      //                         ),
                      //                         child: Row(
                      //                           mainAxisSize: MainAxisSize.min,
                      //                           children: [
                      //                             Padding(
                      //                               padding: const EdgeInsets.all(3),
                      //                               child: ClipRRect(
                      //                                 borderRadius: BorderRadius.circular(100),
                      //                                 child: Image.asset(
                      //                                   'assets/icons/category1.png',
                      //                                   fit: BoxFit.fill,
                      //                                   height: 18,
                      //                                 ),
                      //                               ),
                      //                             ),
                      //                             Text('Category 1', style: setTextStyle(10, FontWeight.w500)),
                      //                             const SizedBox(width: 10,)
                      //                           ],
                      //                         ),
                      //                       ),
                      //                       const SizedBox(height: 10,),
                      //                       Row(
                      //                         children: [
                      //                           Container(
                      //                             decoration: BoxDecoration(
                      //                               borderRadius: BorderRadius.circular(26),
                      //                               color: appColorYellow, //const Color.fromRGBO(141, 205, 251, 1)
                      //                             ),
                      //                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      //                             child: Text('Grade 1', style: setTextStyle(10, FontWeight.w500),),
                      //                           ),
                      //                           const SizedBox(width: 10),
                      //
                      //                           Container(
                      //                             decoration: BoxDecoration(
                      //                               borderRadius: BorderRadius.circular(26),
                      //                               color: const Color.fromRGBO(141, 205, 251, 1), //const Color.fromRGBO(141, 205, 251, 1)
                      //                             ),
                      //                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      //                             child: Text('English', style: setTextStyle(10, FontWeight.w500),),
                      //                           ),
                      //                         ],
                      //                       )
                      //                     ],
                      //                   ),
                      //                 ),
                      //               )
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //       const SizedBox(height: 10,),
                      //       Card(
                      //         surfaceTintColor: Colors.white,
                      //         color: Colors.white,
                      //         elevation: 4,
                      //         child: Padding(
                      //           padding: const EdgeInsets.all(10),
                      //           child: Row(
                      //             crossAxisAlignment: CrossAxisAlignment.start,
                      //             children: [
                      //               Flexible(
                      //                   flex: 4,
                      //                   child: Image.asset('assets/qrImages/contentName.png')),
                      //               Expanded(
                      //                 flex: 7,
                      //                 child: Padding(
                      //                   padding: const EdgeInsets.only(left: 8),
                      //                   child: Column(
                      //                     crossAxisAlignment: CrossAxisAlignment.start,
                      //                     children: [
                      //                       Text(
                      //                         'Content Name',
                      //                         style: setTextStyle(16, FontWeight.w500),
                      //                       ),
                      //                       Text(
                      //                         'Video',
                      //                         style: setTextStyle(12, FontWeight.w400),
                      //                       ),
                      //                       const SizedBox(height: 10,),
                      //                       Row(
                      //                         children: [
                      //                           Container(
                      //                             decoration: BoxDecoration(
                      //                               borderRadius: BorderRadius.circular(26),
                      //                               color: appColorYellow, //const Color.fromRGBO(141, 205, 251, 1)
                      //                             ),
                      //                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      //                             child: Text('Grade 1', style: setTextStyle(10, FontWeight.w500),),
                      //                           ),
                      //                           const SizedBox(width: 10),
                      //
                      //                           Container(
                      //                             decoration: BoxDecoration(
                      //                               borderRadius: BorderRadius.circular(26),
                      //                               color: const Color.fromRGBO(141, 205, 251, 1), //const Color.fromRGBO(141, 205, 251, 1)
                      //                             ),
                      //                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      //                             child: Text('English', style: setTextStyle(10, FontWeight.w500),),
                      //                           ),
                      //                         ],
                      //                       )
                      //                     ],
                      //                   ),
                      //                 ),
                      //               )
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //       const SizedBox(height: 10,),
                      //       Card(
                      //         surfaceTintColor: Colors.white,
                      //         color: Colors.white,
                      //         elevation: 4,
                      //         child: Padding(
                      //           padding: const EdgeInsets.all(10),
                      //           child: Row(
                      //             crossAxisAlignment: CrossAxisAlignment.start,
                      //             children: [
                      //               Flexible(
                      //                   flex: 4,
                      //                   child: Image.asset('assets/qrImages/viewLink.png')),
                      //               Expanded(
                      //                 flex: 7,
                      //                 child: Padding(
                      //                   padding: const EdgeInsets.only(left: 8),
                      //                   child: Column(
                      //                     crossAxisAlignment: CrossAxisAlignment.start,
                      //                     children: [
                      //                       Text(
                      //                         'View Link',
                      //                         style: setTextStyle(16, FontWeight.w500),
                      //                       ),
                      //                       const SizedBox(height: 20,),
                      //                       Row(
                      //                         children: [
                      //                           Container(
                      //                             decoration: BoxDecoration(
                      //                               borderRadius: BorderRadius.circular(26),
                      //                               color: appColorYellow, //const Color.fromRGBO(141, 205, 251, 1)
                      //                             ),
                      //                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      //                             child: Text('Grade 1', style: setTextStyle(10, FontWeight.w500),),
                      //                           ),
                      //                           const SizedBox(width: 10),
                      //
                      //                           Container(
                      //                             decoration: BoxDecoration(
                      //                               borderRadius: BorderRadius.circular(26),
                      //                               color: const Color.fromRGBO(141, 205, 251, 1), //const Color.fromRGBO(141, 205, 251, 1)
                      //                             ),
                      //                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      //                             child: Text('English', style: setTextStyle(10, FontWeight.w500),),
                      //                           ),
                      //                         ],
                      //                       )
                      //                     ],
                      //                   ),
                      //                 ),
                      //               )
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //       const SizedBox(height: 10,),
                      //       Card(
                      //         surfaceTintColor: Colors.white,
                      //         color: Colors.white,
                      //         elevation: 4,
                      //         child: Padding(
                      //           padding: const EdgeInsets.all(10),
                      //           child: Row(
                      //             crossAxisAlignment: CrossAxisAlignment.start,
                      //             children: [
                      //               Flexible(
                      //                   flex: 4,
                      //                   child: Image.asset('assets/qrImages/assessment.png')),
                      //               Expanded(
                      //                 flex: 7,
                      //                 child: Padding(
                      //                   padding: const EdgeInsets.only(left: 8),
                      //                   child: Column(
                      //                     crossAxisAlignment: CrossAxisAlignment.start,
                      //                     children: [
                      //                       Row(
                      //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //                           children: [
                      //                             Text(
                      //                               'Assessment',
                      //                               style: setTextStyle(16, FontWeight.w500),
                      //                             ),
                      //                             Row(
                      //                               children: [
                      //                                 SvgPicture.asset('assets/icons/duration.svg', height: 15,),
                      //                                 const SizedBox(width: 4,),
                      //                                 Text('20 min', style: setTextStyle(11, FontWeight.w400)),
                      //                               ],
                      //                             ),
                      //                           ]
                      //                       ),
                      //                       const SizedBox(height: 20,),
                      //                       Row(
                      //                         children: [
                      //                           Container(
                      //                             decoration: BoxDecoration(
                      //                               borderRadius: BorderRadius.circular(26),
                      //                               color: appColorYellow, //const Color.fromRGBO(141, 205, 251, 1)
                      //                             ),
                      //                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      //                             child: Text('Grade 1', style: setTextStyle(10, FontWeight.w500),),
                      //                           ),
                      //                           const SizedBox(width: 10),
                      //
                      //                           Container(
                      //                             decoration: BoxDecoration(
                      //                               borderRadius: BorderRadius.circular(26),
                      //                               color: const Color.fromRGBO(141, 205, 251, 1), //const Color.fromRGBO(141, 205, 251, 1)
                      //                             ),
                      //                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      //                             child: Text('English', style: setTextStyle(10, FontWeight.w500),),
                      //                           ),
                      //                         ],
                      //                       )
                      //                     ],
                      //                   ),
                      //                 ),
                      //               )
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //       const SizedBox(height: 10,),
                      //       Card(
                      //         surfaceTintColor: Colors.white,
                      //         color: Colors.white,
                      //         elevation: 4,
                      //         child: Padding(
                      //           padding: const EdgeInsets.all(10),
                      //           child: Row(
                      //             crossAxisAlignment: CrossAxisAlignment.start,
                      //             children: [
                      //               Flexible(
                      //                   flex: 4,
                      //                   child: Image.asset('assets/qrImages/formFill.png')),
                      //               Expanded(
                      //                 flex: 7,
                      //                 child: Padding(
                      //                   padding: const EdgeInsets.only(left: 8),
                      //                   child: Column(
                      //                     crossAxisAlignment: CrossAxisAlignment.start,
                      //                     children: [
                      //                       Text(
                      //                         'Form Fill',
                      //                         style: setTextStyle(16, FontWeight.w500),
                      //                       ),
                      //                       Text('Fill this form', style: setTextStyle(12, FontWeight.w400),),
                      //                       const SizedBox(height: 10,),
                      //                       Row(
                      //                         children: [
                      //                           Container(
                      //                             decoration: BoxDecoration(
                      //                               borderRadius: BorderRadius.circular(26),
                      //                               color: appColorYellow, //const Color.fromRGBO(141, 205, 251, 1)
                      //                             ),
                      //                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      //                             child: Text('Grade 1', style: setTextStyle(10, FontWeight.w500),),
                      //                           ),
                      //                           const SizedBox(width: 10),
                      //
                      //                           Container(
                      //                             decoration: BoxDecoration(
                      //                               borderRadius: BorderRadius.circular(26),
                      //                               color: const Color.fromRGBO(141, 205, 251, 1), //const Color.fromRGBO(141, 205, 251, 1)
                      //                             ),
                      //                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      //                             child: Text('English', style: setTextStyle(10, FontWeight.w500),),
                      //                           ),
                      //                         ],
                      //                       )
                      //                     ],
                      //                   ),
                      //                 ),
                      //               )
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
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
    switch(contentItem['type']) {
      case 'Course':
        return Card(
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
                    child: contentItem['courseId']['fileName'] != null?
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                          Constants.capricsUploadsAPI + contentItem['courseId']['fileName'],
                        fit: BoxFit.fill,
                      ),
                    ):
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'assets/qrImages/courseName.png',
                        fit: BoxFit.cover,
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                contentItem['courseId']['name'],
                                style: setTextStyle(16, FontWeight.w500),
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
                                  Text('${contentItem['courseId']['durationValue']} ${contentItem['courseId']['durationUnit']}',
                                      style: setTextStyle(11, FontWeight.w400)),
                                ],
                              ),
                            ]),
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              color: const Color.fromRGBO(255, 231, 247, 1)),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(3),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(100),
                                  child: Image.asset(
                                    'assets/icons/category1.png',
                                    fit: BoxFit.fill,
                                    height: 18,
                                  ),
                                ),
                              ),
                              Text('Category 1',
                                  style: setTextStyle(10, FontWeight.w500)),
                              const SizedBox(
                                width: 10,
                              )
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(26),
                                color:
                                    appColorYellow, //const Color.fromRGBO(141, 205, 251, 1)
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              child: Text(
                                'Grade 1',
                                style: setTextStyle(10, FontWeight.w500),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(26),
                                color: const Color.fromRGBO(141, 205, 251,
                                    1), //const Color.fromRGBO(141, 205, 251, 1)
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              child: Text(
                                'English',
                                style: setTextStyle(10, FontWeight.w500),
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
        );
      case 'Content': return Card(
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
                  child: Image.asset('assets/qrImages/contentName.png')),
              Expanded(
                flex: 7,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Content Name',
                        style: setTextStyle(16, FontWeight.w500),
                      ),
                      Text(
                        'Video',
                        style: setTextStyle(12, FontWeight.w400),
                      ),
                      const SizedBox(height: 10,),
                      Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(26),
                              color: appColorYellow, //const Color.fromRGBO(141, 205, 251, 1)
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            child: Text('Grade 1', style: setTextStyle(10, FontWeight.w500),),
                          ),
                          const SizedBox(width: 10),

                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(26),
                              color: const Color.fromRGBO(141, 205, 251, 1), //const Color.fromRGBO(141, 205, 251, 1)
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            child: Text('English', style: setTextStyle(10, FontWeight.w500),),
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
      );
      case 'Link': return Card(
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
                    child: Image.asset('assets/qrImages/viewLink.png')),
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
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(26),
                                color:
                                    appColorYellow, //const Color.fromRGBO(141, 205, 251, 1)
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              child: Text(
                                'Grade 1',
                                style: setTextStyle(10, FontWeight.w500),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(26),
                                color: const Color.fromRGBO(141, 205, 251,
                                    1), //const Color.fromRGBO(141, 205, 251, 1)
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              child: Text(
                                'English',
                                style: setTextStyle(10, FontWeight.w500),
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
        );
    }
  }
}
