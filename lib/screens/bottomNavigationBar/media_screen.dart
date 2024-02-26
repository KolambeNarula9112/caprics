import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/pod_player_controller_initializer.dart';
import 'package:caprics/models/mediaModels/content_view_models.dart';
import 'package:caprics/models/mediaModels/playlist_models.dart';
import 'package:caprics/screens/media/media_search.dart';
import 'package:caprics/services/mediaService/get_content_view.dart';
import 'package:caprics/services/mediaService/get_playlist.dart';
import 'package:caprics/services/mediaService/new_playlist.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/stateManagementProviders/profile/new_video_playlist_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/media/draggable_bottom_sheet.dart';
import 'package:caprics/widgets/bottomSheets/media/newplay_listbottom_sheet.dart';
import 'package:caprics/widgets/bottomSheets/media/player_bottom_sheet.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/pod_video_player.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:caprics/widgets/video_player_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class MediaScreen extends StatefulWidget {
  const MediaScreen({super.key});

  @override
  State<MediaScreen> createState() => _MediaScreenState();
}

class _MediaScreenState extends State<MediaScreen> with TickerProviderStateMixin {
  List tagList = [
    {
      'tagItem': "Child",
      'selected': false
    },
    {
      'tagItem': "Animal",
      'selected': false
    },
    {
      'tagItem': "Care",
      'selected': false
    },
    {
      'tagItem': "Friendship",
      'selected': false
    },
    {
      'tagItem': "Friendship",
      'selected': false
    },

  ];
  List deepakList = [
    {
      'titleImage': 'assets/images/media1.png',
      'dec': "Poem on my school | My Pride | Proficient Poet ",
    },
    {
      'titleImage': 'assets/images/media1.png',
      'dec': "Poem on my school | My Pride | Proficient Poet",
    },
    {
      'titleImage': 'assets/images/media1.png',
      'dec': "Poem on my school | My Pride | Proficient Poet",
    },
  ];
  List playList = [
    {
      'titleImage': 'assets/images/media1.png',
      'dec': "Poems",
    },
    {
      'titleImage': 'assets/images/media1.png',
      'dec': "Maths",
    },
    {
      'titleImage': 'assets/images/media1.png',
      'dec': "Poems",
    },
    {
      'titleImage': 'assets/images/media1.png',
      'dec': "Maths",
    },
  ];
  List gradeList = [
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
  List classList = [
  {
  'class': "Class 1",
  'selected': false
  },
  {
    'class': "Class 2",
  'selected': false
  },
  {
    'class': "Class 3",
  'selected': false
  },
  {
    'class': "Class 4",
  'selected': false
  },
  {
    'class': "Class 5",
  'selected': false
  },
    {
      'class': "Class 6",
      'selected': false
    },
    {
      'class': "Class 7",
      'selected': false
    },
    {
      'class': "Class 8",
      'selected': false
    },

  ];

  List filters = [
    ['Story', false],
    ['Rhyme', false],
    ['Activity', false],
    ['Craft', false],
  ];
  List videoPlayList = [
    ['Playlist 1', false],
    ['Playlist 2', false],
    ['Playlist 3', false],
    ['Playlist 4', false],
  ];

  late TextEditingController titleController;
  late AnimationController animationController;
  final String url = 'https://vod-progressive.akamaized.net/exp=1708686452~acl=%2Fvimeo-prod-skyfire-std-us%2F01%2F3055%2F16%2F415278112%2F1787882634.mp4~hmac=3a490230130dafd31a226b14e25ce03f5e9d809f8178a76378f0a5a2698f4f34/vimeo-prod-skyfire-std-us/01/3055/16/415278112/1787882634.mp4';

  late Future<ContentViewLogModels> contentViewLogFuture;
  late Future<PlayListModels> playListFuture;


  @override
  void initState() {
    super.initState();
    animationController = AnimationController(vsync: this);
    animationController.duration = const Duration(milliseconds: 500);
    animationController.animateTo(50);
    titleController = TextEditingController();
    contentViewLogFuture = getContentViewLog();
    playListFuture = getPlayList();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FloatingPlayerWidgetProvider>(
        builder: (context, value, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: getBackButtonAppBar(context, 'Media', filter: true, filterFunction: filterFunction, cast: true, search: true, searchFunction: searchFunction),
          body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 50,
                        child: Row(
                          children: [
                            Text(
                              'TAGS',
                              style: setTextStyle(13, FontWeight.w500),
                            ),
                            Flexible(
                              child: ListView.builder(
                                  shrinkWrap: true,
                                  scrollDirection: Axis.horizontal,
                                  itemCount: tagList.length,
                                  itemBuilder: (context, index) {
                                    final tagItem = tagList[index];
                                    return Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, right: 5, top: 10, bottom: 10),
                                      child: InkWell(
                                        onTap: () {
                                          setState(() {
                                            tagItem['selected'] = !tagItem['selected'];
                                          });
                                          },
                                        child: Container(
                                            decoration: BoxDecoration(
                                            color: !tagItem['selected']
                                                ? appColorYellow.withOpacity(.20)
                                                : appColorYellow,
                                            border: Border.all(
                                                color: appColorYellow,
                                                width: 1),
                                            borderRadius: BorderRadius.circular(10)),
                                            child: Padding(
                                              padding: const EdgeInsets.only(left: 8, right: 8, top: 5, bottom: 5),
                                              child: Text(
                                                tagItem['tagItem'],
                                                style: setTextStyle(12, FontWeight.w500),
                                              ),
                                            ),
                                        ),
                                      ),
                                    );
                                  },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Continue for Deepak',
                              style: setTextStyle(15, FontWeight.w600),
                            ),
                            InkWell(
                                onTap: () {},
                                child: Text(
                                  'View all',
                                  style: setTextStyle(13, FontWeight.w500),
                                ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 145,
                        child: ListView.builder(
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemCount: deepakList.length,
                            itemExtent: /*MediaQuery.of(context).size.width-*/ 160,
                            itemBuilder: (context, index) {
                              final deepakItem = deepakList[index];
                              return Padding(
                                padding: const EdgeInsets.only(left: 10, right: 5, top: 10, bottom: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                        clipBehavior: Clip.antiAlias,
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.all(Radius.circular(10)),
                                        ),
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            Image.asset(
                                              deepakItem['titleImage'],
                                              fit: BoxFit.fill,
                                            ),
                                            Positioned(
                                              child: Image.asset(
                                                'assets/icons/playVideo.png',
                                                height: 28,
                                              ),
                                            )
                                          ],
                                        ),
                                    ),
                                    Text(
                                      deepakItem['dec'],
                                      style: setTextStyle(10, FontWeight.w500),
                                      softWrap: true,
                                      maxLines: 3,
                                    ),
                                  ],
                                ),
                              );
                            },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Playlists', style: setTextStyle(15, FontWeight.w600),),
                            InkWell(
                                onTap: () {},
                                child: Text(
                                  'View all',
                                  style: setTextStyle(13, FontWeight.w500),
                                ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: FutureBuilder<PlayListModels>(
                                future: playListFuture,
                                builder: (context,snapshot){
                                  if (snapshot.connectionState == ConnectionState.waiting) {
                                    return Container(
                                      height: 200,
                                      child: Center(
                                        child: CircularProgressIndicator(color: appColorYellow,),),
                                    );
                                  }
                                  else if (snapshot.hasError) {
                                    return Center(
                                      child: Text(
                                        "Something Went Wrong ${snapshot.error.toString()}",
                                        style: setTextStyle(15, FontWeight.w600),
                                      ),
                                    );
                                  }
                                  else if (!snapshot.hasData) {
                                    return Container(
                                      width: 100,
                                      height: 100,
                                      color: Colors.red,
                                    ); // Replace with an appropriate loading state
                                  }
                                  else if(snapshot.hasData){
                                    final playListData = snapshot.data;
                                    return Column(
                                      children: [
                                        if(playListData!.playlist!.isNotEmpty)
                                          SizedBox(
                                            height: 110,
                                            child: ListView.builder(
                                                shrinkWrap: true,
                                                scrollDirection: Axis.horizontal,
                                                itemCount: playListData.playlist?.length,
                                                itemExtent: /*MediaQuery.of(context).size.width-*/
                                                130,
                                                itemBuilder: (context, index) {
                                                  final playListItem = playListData.playlist?[index];
                                                  if(playListItem!.contents != null){
                                                    return Padding(
                                                      padding: const EdgeInsets.only(left: 5, right: 5, top: 10, bottom: 0),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Stack(
                                                            alignment: Alignment.center,
                                                            clipBehavior: Clip.none,
                                                            children: [
                                                              Positioned(
                                                                top: -3,
                                                                child: Container(
                                                                  height: 50,
                                                                  width: 110,
                                                                  // clipBehavior: Clip.antiAlias,
                                                                  decoration: BoxDecoration(
                                                                    color: appColorYellow.withOpacity(.80),
                                                                    borderRadius:
                                                                    const BorderRadius.all(Radius.circular(12)),
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                  clipBehavior: Clip.antiAlias,
                                                                  decoration: const BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(12)),),
                                                                  child: playListItem.contents!.isNotEmpty
                                                                      ?  Image.network(
                                                                    Constants.capricsUploadsAPI + (playListItem.contents?[0].thumbnail?.fileName ?? 'assets/images/media1.png') ,
                                                                    fit: BoxFit.cover,)
                                                                      : Image.asset('assets/images/media1.png',fit: BoxFit.cover)
                                                              ),
                                                              Positioned(
                                                                child: Container(
                                                                  width: 130,
                                                                  height: 70,
                                                                  clipBehavior: Clip.antiAlias,
                                                                  decoration: BoxDecoration(
                                                                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                                                                      color: appColorBlack.withOpacity(.70)),
                                                                  child: Column(
                                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                                    children: [
                                                                      Image.asset('assets/icons/clock.png', height: 20,),
                                                                      const SizedBox(height: 5,),
                                                                      Text('${playListItem.contents?.length} Videos',
                                                                        style: setTextStyle(10, FontWeight.w400, Colors.white),
                                                                      )
                                                                    ],
                                                                  ),
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                          Padding(
                                                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                                                            child: Row(
                                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                              children: [
                                                                playListItem.contents!.isNotEmpty
                                                                ? Text(
                                                                  '${playListItem.contents?[0].description}',
                                                                  style: setTextStyle(12, FontWeight.w500),
                                                                  softWrap: true,
                                                                )
                                                                : Text(
                                                                  'playList',
                                                                  style: setTextStyle(12, FontWeight.w500),
                                                                  softWrap: true,
                                                                ),
                                                                InkWell(
                                                                    onTap: () {},
                                                                    child: Image.asset('assets/icons/more.png', height: 15,)
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  }
                                                  else{
                                                    return SizedBox(
                                                      child: Center(
                                                          child: Text('PlayList Data is Empty',
                                                            style: setTextStyle(15, FontWeight.w600),
                                                          )),
                                                    );
                                                  }

                                                }),
                                          ),

                                        if (playListData.playlist!.isEmpty)
                                          Container(
                                            height: 100,
                                            child: Center(
                                                child: Text('PlayList is Empty',
                                                  style: setTextStyle(15, FontWeight.w600),
                                                )),
                                          ),
                                      ],
                                    );
                                  }
                                  else{
                                    return Container();
                                  }
                                }),
                          ),
                          const SizedBox(width: 10,),
                          InkWell(
                            onTap: (){
                              addPlayListBottomSheet(context);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: appColorYellow.withOpacity(.30)),
                              child: const Padding(
                                padding: EdgeInsets.all(12),
                                child: Icon(Icons.add),
                              ),
                            ),
                          ),
                        ],
                    ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: FutureBuilder<ContentViewLogModels>(
                            future: contentViewLogFuture,
                            builder: (context,snapshot){
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return Container(
                                  height: 200,
                                  child: Center(
                                    child: CircularProgressIndicator(color: appColorYellow,),),
                                );
                              }
                              else if (snapshot.hasError) {
                                return Center(
                                  child: Text(
                                    "Something Went Wrong ${snapshot.error.toString()}",
                                    style: setTextStyle(15, FontWeight.w600),
                                  ),
                                );
                              }
                              else if (!snapshot.hasData) {
                                return Container(
                                  width: 100,
                                  height: 100,
                                  color: Colors.red,
                                ); // Replace with an appropriate loading state
                              }
                              else if(snapshot.hasData){
                                final contentViewDetails = snapshot.data;
                                return Column(
                                  children: [
                                    if(contentViewDetails!.data!.isNotEmpty)
                                      Padding(
                                        padding:const EdgeInsets.symmetric(vertical: 10),
                                        child: ListView.builder(
                                            shrinkWrap: true,
                                            physics: const NeverScrollableScrollPhysics(),
                                            itemCount: contentViewDetails.data?.length,
                                            itemExtent: 220, itemBuilder: (context, index) {
                                          final contentItem = contentViewDetails.data?[index];
                                          if(contentItem!.contentId != null){
                                            return GestureDetector(
                                              onTap: () {
                                                value.setHeightOfBottomSheet(MediaQuery.of(context).size.height);
                                                // value.setBottomPlayerVisibilityStatus(true);
                                                // showModalBottomSheet(
                                                //     context: context,
                                                //     backgroundColor: Colors.transparent,
                                                //     barrierColor: Colors.white,
                                                //     useSafeArea: true,
                                                //     enableDrag: false,
                                                //     shape: const RoundedRectangleBorder(),
                                                //     isScrollControlled: true,
                                                //     builder: (context) {
                                                //       return const PlayerBottomSheet();
                                                //     },
                                                //     anchorPoint: const Offset(0, 200),
                                                //     transitionAnimationController: animationController).whenComplete(() {
                                                //       Provider.of<FloatingPlayerWidgetProvider>(context, listen: false).setHeightOfBottomSheet(MediaQuery.of(context).size.height*0.1);
                                                //     },
                                                // );
                                              },
                                              child: Card(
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
                                                              child: Image.network(
                                                                Constants.capricsUploadsAPI + (contentItem!.contentId?.thumbnail?.fileName ?? '') ,
                                                                fit: BoxFit.cover,
                                                              ),
                                                            ),
                                                          ),
                                                          Image.asset(
                                                            contentItem.contentId!.contentType == 'Video'
                                                                ? 'assets/icons/playVideo.png'
                                                                :  contentItem.contentId!.contentType == 'Audio'
                                                                ? 'assets/icons/playMusic.png' : '',
                                                            scale: 1.5,
                                                          ),
                                                          Positioned(
                                                            top: 10,
                                                            left: 10,
                                                            child: Container(
                                                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(40), color: appColorYellow),
                                                              child: Padding(
                                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                                                child: Text('Grade', style: setTextStyle(10, FontWeight.w500),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Positioned(
                                                            bottom: 10,
                                                            left: 10,
                                                            child: Container(
                                                              decoration: BoxDecoration(
                                                                  borderRadius:
                                                                  BorderRadius.circular(40),
                                                                  color: appColorSkyBlue),
                                                              child: Padding(
                                                                padding:
                                                                const EdgeInsets.symmetric(
                                                                    horizontal: 8,
                                                                    vertical: 3),
                                                                child: Text(
                                                                  'Math',
                                                                  style: setTextStyle(
                                                                      10, FontWeight.w500),
                                                                ),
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
                                                          mainAxisSize: MainAxisSize.min,
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment.start,
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment:
                                                              MainAxisAlignment.spaceBetween,
                                                              children: [
                                                                Flexible(
                                                                    child: Text(
                                                                      '${contentItem.contentId!.title}',
                                                                      maxLines: 2,
                                                                      overflow: TextOverflow.ellipsis,
                                                                      style: setTextStyle(
                                                                          12,
                                                                          FontWeight.w500,
                                                                          appColorBlack
                                                                              .withOpacity(.80)),
                                                                    )),
                                                                const SizedBox(
                                                                  width: 10,
                                                                ),
                                                                InkWell(
                                                                    onTap: () {
                                                                      menuBottomSheet();
                                                                    },
                                                                    child: Image.asset(
                                                                      'assets/icons/more.png',
                                                                      height: 15,
                                                                    )),
                                                              ],
                                                            ),
                                                            const SizedBox(
                                                              height: 5,
                                                            ),
                                                            Flexible(
                                                                child: Text(
                                                                    '${contentItem.contentId!.description}',
                                                                    style: setTextStyle(
                                                                        12, FontWeight.w400))),
                                                          ]),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          }
                                          else{
                                            return SizedBox(
                                              //height: 100,
                                              child: Center(
                                                  child: Text('Content Data is Empty',
                                                    style: setTextStyle(15, FontWeight.w600),
                                                  )),
                                            );
                                          }

                                        }),
                                      ),

                                    if (contentViewDetails.data!.isEmpty)
                                      Container(
                                        height: 100,
                                        child: Center(
                                            child: Text('content view is Empty',
                                              style: setTextStyle(15, FontWeight.w600),
                                            )),
                                      ),
                                  ],
                                );
                              }
                              else{
                                return Container();
                              }
                            }),

                  ),
                ],
              ),
            ),
          )),
          bottomSheet: DraggableBottomSheet(),

        );
      },
    );

  }

  filterFunction(){
   //nextScreen(context, MyClassesViewAll());
   filterBottomSheet();
  }
  menuBottomSheet() {
    return showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: Colors.white,
        context: context,
        builder: (context) => StatefulBuilder(builder: (context, setState) {
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: -35,
                right: 15,
                child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(
                      Icons.close,
                      size: 35,
                      color: Colors.white,
                    )),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20,right: 10,top: 25,bottom: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWell(
                      onTap: (){

                      },
                      child: Row(
                        children: [
                          Image.asset('assets/icons/play_next.png',height: 25,),
                          const SizedBox(width: 15,),
                          Text('Play next in queue',style: setTextStyle(16, FontWeight.w500),)
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: InkWell(
                        onTap: (){
                          savePlayListBottomSheet();
                        },
                        child: Row(
                          children: [
                            Image.asset('assets/icons/save_playlist.png',height: 25,),
                            const SizedBox(width: 15,),
                            Text('Save to playlist',style: setTextStyle(16, FontWeight.w500),)
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: (){

                      },
                      child: Row(
                        children: [
                          Image.asset('assets/icons/download_video.png',height: 25,),
                          const SizedBox(width: 15,),
                          Text('Download Video',style: setTextStyle(16, FontWeight.w500),)
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );

        }));
  }
  filterBottomSheet() {
    return showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: Colors.white,
        context: context,
        builder: (context) => StatefulBuilder(builder: (context, setState) {
          return Stack(
            clipBehavior: Clip.none,
            children: [
              // Positioned(
              //   top: -35,
              //   right: 15,
              //   child: InkWell(
              //       onTap: () {
              //         Navigator.pop(context);
              //       },
              //       child: const Icon(
              //         Icons.close,
              //         size: 35,
              //         color: Colors.white,
              //       )),
              // ),
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: SvgPicture.asset(
                                  'assets/icons/backArrow.svg',
                                  height: 18,
                                ),
                              ),
                            ),
                            Text(
                              'Filter',
                              style: setTextStyle(20, FontWeight.w600),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 20.0),
                          child: Text(
                            'Reset',
                            style: setTextStyle(18, FontWeight.w400),
                          ),
                        ),
                      ],
                    ),
                    const Divider(),
                    Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text('Class',style: setTextStyle(20, FontWeight.w600),),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        height: 100,
                        child: GridView.builder(
                            scrollDirection: Axis.vertical,
                            shrinkWrap: true,
                            itemCount: classList.length,
                            // The length Of the array
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              crossAxisSpacing: 5,
                              childAspectRatio: 2,
                              mainAxisSpacing: 2,
                            ),
                            itemBuilder: (context, index) {
                              final classItem = classList[index];
                              return Padding(
                                padding: const EdgeInsets.only(left: 5, right: 5, top: 5, bottom: 5),
                                child: InkWell(
                                  onTap: (){
                                    setState(() {
                                      classItem['selected'] = !classItem['selected'];
                                    });
                                  },
                                  child: Container(
                                      decoration: BoxDecoration(
                                          color: !classItem['selected']
                                              ? appColorYellow.withOpacity(.20)
                                              : appColorYellow,
                                          border: Border.all(
                                              color: appColorYellow,
                                              width: 1
                                          ),
                                          borderRadius: BorderRadius.circular(10)
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 8,right: 8,top: 2,bottom: 2),
                                        child: Align(
                                            alignment: Alignment.center,
                                            child: Text(classItem['class'], style: setTextStyle(12, FontWeight.w500),)),
                                      )),
                                ),
                              );
                            }),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child:  Divider(),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 15,right: 15,bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Category',style: setTextStyle(20, FontWeight.w600),),
                          for (int i = 0; i < filters.length; i++)
                            Row(
                              children: [
                                Checkbox(
                                    value: filters[i][1],
                                    activeColor: appColorYellow,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5),),
                                    materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                    visualDensity:
                                    const VisualDensity(horizontal: -4.0),
                                    onChanged: (val) {
                                      setState(() {
                                        filters[i][1] = val!;
                                      });
                                    }),
                                const SizedBox(width: 10,),
                                Text(
                                  filters[i][0],
                                  style: setTextStyle(17, FontWeight.w500),
                                )
                              ],
                            )
                        ],
                      ),
                    ),
                    bottomSheetsButton(context, 'Apply', () {}),
                  ],
                ),
              ),
            ],
          );

        }));
  }
  savePlayListBottomSheet() {
    return showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: Colors.white,
        context: context,
        builder: (context) => StatefulBuilder(builder: (context, setState) {
          return Consumer<UpdateSaveListProvider>(
              builder: (context,value,child){
                  return  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Positioned(
                      //   top: -35,
                      //   right: 15,
                      //   child: InkWell(
                      //       onTap: () {
                      //         Navigator.pop(context);
                      //       },
                      //       child: const Icon(
                      //         Icons.close,
                      //         size: 35,
                      //         color: Colors.white,
                      //       )),
                      // ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 10),
                                        child: IconButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          icon: SvgPicture.asset(
                                            'assets/icons/backArrow.svg',
                                            height: 18,
                                          ),
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          'Save video to playlist',
                                          style: setTextStyle(18, FontWeight.w600),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left:30,right: 20.0),
                                  child: InkWell(
                                    onTap: (){
                                      Navigator.pop(context);
                                      newPlayListBottomSheet();
                                    },
                                    child: Text(
                                      '+ New playlist',
                                      style: setTextStyle(14, FontWeight.w400,appColorYellow),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const Divider(),
                            Padding(
                              padding: const EdgeInsets.only(left: 15,right: 15,bottom: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  for (int i = 0; i < value.videoPlayList.length; i++)
                                    GestureDetector(
                                      onTap: () {
                                        value.videoPlayList[i]['value'] = !value.videoPlayList[i]['value'];
                                        setState((){});
                                      },
                                      child: Row(
                                        children: [
                                          Checkbox(
                                              value: value.videoPlayList[i]['value'],
                                              activeColor: appColorYellow,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(5),
                                              ),
                                              materialTapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                              visualDensity:
                                              const VisualDensity(horizontal: -4.0),
                                              onChanged: (val) {
                                                setState(() {
                                                  value.videoPlayList[i]['value'] = val; //!value.videoPlayList[i]['value'];
                                                });
                                              }),
                                          const SizedBox(width: 10,),
                                          Text(
                                            value.videoPlayList[i]['title'],
                                            style: setTextStyle(17, FontWeight.w500),
                                          )
                                        ],
                                      ),
                                    )
                                ],
                              ),
                            ),
                            bottomSheetsButton(context, 'Apply', () { }),
                          ],
                        ),
                      ),
                    ],
          ); });

        }));
  }
  newPlayListBottomSheet() {
    return showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: Colors.white,
        context: context,
        builder: (context) => StatefulBuilder(builder: (context, setState) {
          return Consumer<UpdateSaveListProvider>(
              builder: (context,value,child){
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Positioned(
                    //   top: -35,
                    //   right: 15,
                    //   child: InkWell(
                    //       onTap: () {
                    //         Navigator.pop(context);
                    //       },
                    //       child: const Icon(
                    //         Icons.close,
                    //         size: 35,
                    //         color: Colors.white,
                    //       )),
                    // ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 10),
                                      child: IconButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                          savePlayListBottomSheet();
                                        },
                                        icon: SvgPicture.asset(
                                          'assets/icons/backArrow.svg',
                                          height: 18,
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        'New Playlist',
                                        style: setTextStyle(18, FontWeight.w600),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Divider(),
                          Padding(
                            padding: const EdgeInsets.only(top: 10,bottom: 25,left: 15,right: 15),
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  decoration: containerBorder(),
                                  child: TextFormField(
                                    controller: titleController,
                                    cursorColor: Colors.black,
                                    style: setTextStyle(14, FontWeight.w500),
                                    decoration: editInputDecoration,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please enter Title';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                textFieldTitle(title:'Title')
                              ],
                            ),
                          ),
                          bottomSheetsButton(context, 'Apply', () {
                            value.setVideoPlaylist({'title': titleController.text, 'value': false});
                            titleController.clear();
                            Navigator.pop(context);
                            savePlayListBottomSheet();
                          }),
                        ],
                      ),
                    ),
                  ],
                );
              });
            
            
            

        }));
  }

  searchFunction(){
    showSearch(
      context: context,
      delegate: MediaSearchDelegate(),

    );
  }

}
