import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/mediaModels/add_playlist_content_models.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/filters.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

import 'get_playlist.dart';

class NewPlayList extends StatefulWidget {
  const NewPlayList({super.key});

  @override
  State<NewPlayList> createState() => _NewPlayListState();
}

class _NewPlayListState extends State<NewPlayList> {


  late Future<AddPlayListContentModels> addPlayListContentFuture;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    addPlayListContentFuture = getAddPlayListContents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Add Videos'),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child:
                      Row(
                        children: [
                          Container(
                            clipBehavior: Clip.antiAlias,
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                            ),
                            child: Image.asset(
                              'assets/images/media1.png',
                              fit: BoxFit.fill,
                              height: 75,
                            ),
                          ),
                          Text('feel the song',style: setTextStyle(15, FontWeight.w500),)
                        ],
                      )


                    // FutureBuilder<AddPlayListContentModels>(
                    //     future: addPlayListContentFuture,
                    //     builder: (context,snapshot){
                    //       if (snapshot.connectionState == ConnectionState.waiting) {
                    //         return Container(
                    //           height: 200,
                    //           child: Center(
                    //             child: CircularProgressIndicator(color: appColorYellow,),),
                    //         );
                    //       }
                    //       else if (snapshot.hasError) {
                    //         return Center(
                    //           child: Text(
                    //             "Something Went Wrong ${snapshot.error.toString()}",
                    //             style: setTextStyle(15, FontWeight.w600),
                    //           ),
                    //         );
                    //       }
                    //       else if (!snapshot.hasData) {
                    //         return Container(
                    //           width: 100,
                    //           height: 100,
                    //           color: Colors.red,
                    //         ); // Replace with an appropriate loading state
                    //       }
                    //       else if(snapshot.hasData){
                    //         final addContentList = snapshot.data;
                    //         return Column(
                    //           children: [
                    //             if(addContentList!.content!.isNotEmpty)
                    //               Padding(
                    //                 padding:const EdgeInsets.symmetric(vertical: 10),
                    //                 child: ListView.builder(
                    //                     shrinkWrap: true,
                    //                     physics: const NeverScrollableScrollPhysics(),
                    //                     itemCount: addContentList.content?.length,
                    //                     itemExtent: 220, itemBuilder: (context, index) {
                    //                   final contentItem = addContentList.content?[index];
                    //                   if(contentItem!.thumbnail != null){
                    //                     return Card(
                    //                       surfaceTintColor: Colors.white,
                    //                       color: Colors.white,
                    //                       elevation: 4,
                    //                       child: Column(
                    //                         children: [
                    //                           Flexible(
                    //                             child: Stack(
                    //                               alignment: Alignment.center,
                    //                               fit: StackFit.expand,
                    //                               children: [
                    //                                 Padding(
                    //                                   padding: const EdgeInsets.all(0),
                    //                                   child: ClipRRect(
                    //                                     borderRadius: BorderRadius.circular(10),
                    //                                     child: Image.network(
                    //                                       Constants.capricsUploadsAPI + (contentItem!.contentId?.thumbnail?.fileName ?? '') ,
                    //                                       fit: BoxFit.cover,
                    //                                     ),
                    //                                   ),
                    //                                 ),
                    //                                 Image.asset(
                    //                                   contentItem.contentId!.contentType == 'Video'
                    //                                       ? 'assets/icons/playVideo.png'
                    //                                       :  contentItem.contentId!.contentType == 'Audio'
                    //                                       ? 'assets/icons/playMusic.png' : '',
                    //                                   scale: 1.5,
                    //                                 ),
                    //                                 Positioned(
                    //                                   top: 10,
                    //                                   left: 10,
                    //                                   child: Container(
                    //                                     decoration: BoxDecoration(borderRadius: BorderRadius.circular(40), color: appColorYellow),
                    //                                     child: Padding(
                    //                                       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    //                                       child: Text('Grade', style: setTextStyle(10, FontWeight.w500),
                    //                                       ),
                    //                                     ),
                    //                                   ),
                    //                                 ),
                    //                                 Positioned(
                    //                                   bottom: 10,
                    //                                   left: 10,
                    //                                   child: Container(
                    //                                     decoration: BoxDecoration(
                    //                                         borderRadius:
                    //                                         BorderRadius.circular(40),
                    //                                         color: appColorSkyBlue),
                    //                                     child: Padding(
                    //                                       padding:
                    //                                       const EdgeInsets.symmetric(
                    //                                           horizontal: 8,
                    //                                           vertical: 3),
                    //                                       child: Text(
                    //                                         'Math',
                    //                                         style: setTextStyle(
                    //                                             10, FontWeight.w500),
                    //                                       ),
                    //                                     ),
                    //                                   ),
                    //                                 ),
                    //                               ],
                    //                             ),
                    //                           ),
                    //                           Padding(
                    //                             padding: const EdgeInsets.symmetric(
                    //                                 horizontal: 12, vertical: 5),
                    //                             child: Column(
                    //                                 mainAxisSize: MainAxisSize.min,
                    //                                 crossAxisAlignment:
                    //                                 CrossAxisAlignment.start,
                    //                                 children: [
                    //                                   Row(
                    //                                     mainAxisAlignment:
                    //                                     MainAxisAlignment.spaceBetween,
                    //                                     children: [
                    //                                       Flexible(
                    //                                           child: Text(
                    //                                             '${contentItem.contentId!.title}',
                    //                                             maxLines: 2,
                    //                                             overflow: TextOverflow.ellipsis,
                    //                                             style: setTextStyle(
                    //                                                 12,
                    //                                                 FontWeight.w500,
                    //                                                 appColorBlack
                    //                                                     .withOpacity(.80)),
                    //                                           )),
                    //                                       const SizedBox(
                    //                                         width: 10,
                    //                                       ),
                    //                                       InkWell(
                    //                                           onTap: () {
                    //                                             menuBottomSheet();
                    //                                           },
                    //                                           child: Image.asset(
                    //                                             'assets/icons/more.png',
                    //                                             height: 15,
                    //                                           )),
                    //                                     ],
                    //                                   ),
                    //                                   const SizedBox(
                    //                                     height: 5,
                    //                                   ),
                    //                                   Flexible(
                    //                                       child: Text(
                    //                                           '${contentItem.contentId!.description}',
                    //                                           style: setTextStyle(
                    //                                               12, FontWeight.w400))),
                    //                                 ]),
                    //                           ),
                    //                         ],
                    //                       ),
                    //                     );
                    //                   }
                    //                   else{
                    //                     return SizedBox(
                    //                       //height: 100,
                    //                       child: Center(
                    //                           child: Text('Content Data is Empty',
                    //                             style: setTextStyle(15, FontWeight.w600),
                    //                           )),
                    //                     );
                    //                   }
                    //
                    //                 }),
                    //               ),
                    //
                    //             if (addContentList.content!.isEmpty)
                    //               Container(
                    //                 height: 100,
                    //                 child: Center(
                    //                     child: Text('content view is Empty',
                    //                       style: setTextStyle(15, FontWeight.w600),
                    //                     )),
                    //               ),
                    //           ],
                    //         );
                    //       }
                    //       else{
                    //         return Container();
                    //       }
                    //     }),

                  ),
                ],
              ),

            ),
          )
      ),
    );
  }
}
