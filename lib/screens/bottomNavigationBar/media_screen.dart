import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/subjectModels/master_subject_model.dart';
import 'package:caprics/screens/media/cast_media.dart';
import 'package:caprics/screens/media/media_search_delegate.dart';
import 'package:caprics/services/media/dashboardContent/media_dashboard_content.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/models/mediaModels/recent_viewed_content__models.dart';
import 'package:caprics/services/media/recentContent/get_content_view_log.dart';
import 'package:caprics/stateManagementProviders/media/get_all_playlist_provider.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/media/create_new_playlist.dart';
import 'package:caprics/widgets/bottomSheets/media/dashboard_content_more_options.dart';
import 'package:caprics/widgets/bottomSheets/media/draggable_bottom_sheet.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert' as convert;

class MediaScreen extends StatefulWidget {
  const MediaScreen({super.key});

  @override
  State<MediaScreen> createState() => _MediaScreenState();
}

class _MediaScreenState extends State<MediaScreen>  {
  List<Map<String, bool>> tagList = [];
  List<String> uniqueTags = [], selectedTags = [];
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
  List content =[];
  List filteredContent =[];

  bool gradesFetched =false, subjectsFetched = false, dataFetched = false;
  late List<GradeModel> grades;
  late List<MasterSubjectModel> subjects;
  late TextEditingController titleController;
  late AnimationController animationController;
  late Future dashboardMediaContent;
  final String url = 'https://vod-progressive.akamaized.net/exp=1709562049~acl=%2Fvimeo-prod-skyfire-std-us%2F01%2F1798%2F15%2F383991325%2F1613929065.mp4~hmac=a33c39ceea94880cb71cedfac34240645b3f9278bed11513656d44a84f29cbb3/vimeo-prod-skyfire-std-us/01/1798/15/383991325/1613929065.mp4?filename=file.mp4';

  late Future<List<RecentViewedContentModel>> recentViewedContentFuture;


  @override
  void initState() {
    super.initState();
    dashboardMediaContent = getMediaDashboardContent();
    getMediaDashboardContent().then((value) {
      content = value['content'];
      filteredContent = value['content'];
      for(var item in value['content']) {
        for(var tag in item['tags']) {
          if(!uniqueTags.contains(tag)) {
            uniqueTags.add(tag);
            tagList.add({tag: false});
          }
        }
      }
      dataFetched = true;
      setState(() {});
    });
    getGrades().then((value) {
      grades = value;
      gradesFetched = true;
      if(mounted) {
        setState(() {});
      }
    });
    getMasterSubjects().then((value) {
      subjects = value;
      subjectsFetched = true;
      if(mounted) {
        setState(() {});
      }
    });
    titleController = TextEditingController();
    recentViewedContentFuture = getRecentViewedContentLog();
    Provider.of<GetAllPlaylistProvider>(context, listen: false).getPlaylists();
  }

  getGradeName(gradeId) {
    for(var grade in grades) {
      if(grade.gradeId.toString() == gradeId) {
        return grade.gradeName;
      }
    }
    return 'Grade-Name';
  }

  getSubjectName(subjectId) {
    for(var subject in subjects) {
      if(subject.id == subjectId){
        return subject.name;
      }
    }
    return 'Subject-Name';
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<FloatingPlayerWidgetProvider, GetAllPlaylistProvider>(
        builder: (context, value, allPlaylists, child) {
        return  dataFetched?
        Scaffold(
          backgroundColor: Colors.white,
          appBar: getBackButtonAppBar(
              context, '',
              filter: true,
              filterFunction: filterBottomSheet,
              cast: value.getBottomPlayerVisibilityStatus,
              castFunction: castScreen,
              search: true,
              searchFunction: searchFunction
          ),
          body: SafeArea(
              child:
              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15, top: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if(tagList.isNotEmpty)
                        Row(
                          children: [
                            Text(
                              'TAGS',
                              style: setTextStyle(13, FontWeight.w500),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Wrap(
                                    spacing: 8,
                                    children: tagList.map((tag) {
                                      return GestureDetector(
                                        onTap: () {
                                          filteredContent = [];
                                          tag[tag.keys.first] = !tag[tag.keys.first]!;
                                          if(!selectedTags.contains(tag.keys.first) && tag.values.first) {
                                            selectedTags.add(tag.keys.first);
                                          }
                                          else if(selectedTags.contains(tag.keys.first) && !tag.values.first) {
                                            selectedTags.remove(tag.keys.first);
                                          }
                                          if(selectedTags.isNotEmpty) {
                                            filteredContent = content.where((item) {
                                              bool addOrNot = false;
                                              for(var tag in tagList) {
                                                if(tag.values.first && item['tags'].contains(tag.keys.first)) {
                                                  addOrNot = true;
                                                  break;
                                                }
                                              }
                                              return addOrNot;
                                            }).toList();
                                          } else {
                                            filteredContent = [...content];
                                          }
                                          setState(() {});
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                              color: tag.values.first
                                                  ? appColorYellow
                                                  : appColorYellow.withOpacity(.20),
                                              border: Border.all(color: appColorYellow, width: 1),
                                              borderRadius: BorderRadius.circular(10)
                                          ),
                                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                                          child: Text(
                                            tag.keys.first,
                                            style: setTextStyle(12, FontWeight.w500),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                )
                            )

                          ],
                        ),
                      FutureBuilder(
                          future: recentViewedContentFuture,
                          builder: (context, snapshot) {
                            if(snapshot.connectionState == ConnectionState.waiting) {
                              return Center(
                                child: getCircularProgressIndicator(),
                              );
                            }
                            else if(snapshot.hasData) {
                              List<RecentViewedContentModel> recentViewedContent = snapshot.data!;

                              return snapshot.data!.isNotEmpty?
                              Column(
                                children: [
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
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Wrap(
                                      children: recentViewedContent.map((e) {
                                        final contentItem = e;
                                        return contentItem.contentId!=null?
                                        Padding(
                                          padding: const EdgeInsets.only(left: 10, right: 5, top: 10, bottom: 10),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                clipBehavior: Clip.antiAlias,
                                                width: 150,
                                                decoration: const BoxDecoration(
                                                  borderRadius: BorderRadius.all(Radius.circular(10)),
                                                ),
                                                child: Stack(
                                                  alignment: Alignment.center,
                                                  children: [
                                                    (contentItem.contentId?.thumbnail?.fileName != null)?
                                                    Image.network(
                                                        Constants.capricsUploadsAPI+ (contentItem.contentId?.thumbnail?.fileName ?? '')
                                                    ):
                                                    Image.asset(
                                                        'assets/images/media1.png'
                                                    ),
                                                    contentItem.contentId?.contentType?.toLowerCase() == 'video'?
                                                    Image.asset(
                                                      'assets/icons/playVideo.png',
                                                      scale: 1.9,
                                                    ):
                                                    Image.asset(
                                                      'assets/icons/playMusic.png',
                                                      scale: 1.9,
                                                    )
                                                  ],
                                                ),
                                              ),
                                              Text(
                                                contentItem.contentId?.title ?? 'Title',
                                                style: setTextStyle(10, FontWeight.w500),
                                                softWrap: true,
                                                maxLines: 3,
                                              ),
                                            ],
                                          ),
                                        ):
                                        const SizedBox.shrink();
                                      }).toList(),
                                    ),
                                  )
                                ],
                              ):
                              const SizedBox.shrink();
                            }
                            return Center(child: Text('Failed to load recent viewed content!', style: setTextStyle(22, FontWeight.w500)));
                          }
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Column(
                                children: [
                                  if(allPlaylists.playListGetter == null)
                                    const SizedBox()
                                  else if(allPlaylists.playListGetter!.playlist!.isNotEmpty)
                                    SizedBox(
                                      height: 110,
                                      child: ListView.builder(
                                          shrinkWrap: true,
                                          scrollDirection: Axis.horizontal,
                                          itemCount: allPlaylists.playListGetter!.playlist?.length,
                                          itemExtent: /*MediaQuery.of(context).size.width-*/
                                          130,
                                          itemBuilder: (context, index) {
                                            final playListItem = allPlaylists.playListGetter!.playlist?[index];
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
                                                            child: (playListItem.contents!.isNotEmpty)
                                                                ? (playListItem.contents?[0].thumbnail?.fileName != null ?
                                                            Image.network(
                                                                Constants.capricsUploadsAPI + (playListItem.contents![0].thumbnail!.fileName!),
                                                                fit: BoxFit.cover
                                                            )
                                                                : Image.asset('assets/images/media1.png',fit: BoxFit.cover))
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
                                                                Text('${playListItem.contents?.length} ${playListItem.contents!.length > 1?'Videos': 'Video'}',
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
                                                          Text(
                                                            '${playListItem.playlistName}',
                                                            style: setTextStyle(12, FontWeight.w500),
                                                            softWrap: true,
                                                          ),
                                                          InkWell(
                                                              onTap: () {},
                                                              child: const Icon(Icons.more_vert_rounded, size: 15,)
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }
                                            else{
                                              return Center(
                                                  child: Text('PlayList Data is Empty',
                                                    style: setTextStyle(15, FontWeight.w600),
                                                  )
                                              );
                                            }
                                          }),
                                    )
                                  else if(allPlaylists.playListGetter!.playlist!.isEmpty)
                                      SizedBox(
                                        height: 100,
                                        child: Center(
                                            child: Text('PlayList is Empty',
                                              style: setTextStyle(15, FontWeight.w600),
                                            )),
                                      ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10,),
                            InkWell(
                              onTap: (){
                                showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.white,
                                  context: context,
                                  builder: (context) => const CreateNewPlaylist(),
                                );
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
                            ),]
                      ),
                      (subjectsFetched && gradesFetched)?
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: filteredContent.length,
                          itemExtent: 220, itemBuilder: (context, index) {
                            var currentContentItem = filteredContent[index];
                            return GestureDetector(
                                    onTap: () {
                                      value.setBottomPlayerVisibilityStatus(
                                          true);
                                      value.flushQueue(true);
                                      value.updateVideoQueue(
                                          url /*currentContentItem['contentUrl']*/);
                                      value.setHeightOfBottomSheet(
                                          MediaQuery.of(context).size.height);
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
                                      //     transitionAnimationController: animationController).
                                      // whenComplete(() {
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
                                                  padding:
                                                      const EdgeInsets.all(0),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    child: currentContentItem[
                                                                'thumbnail'] !=
                                                            null
                                                        ? Image.network(
                                                            Constants
                                                                    .capricsUploadsAPI +
                                                                currentContentItem[
                                                                        'thumbnail']
                                                                    [
                                                                    'fileName'],
                                                            fit: BoxFit.cover,
                                                          )
                                                        : Image.asset(
                                                            'assets/images/media1.png',
                                                            fit: BoxFit.cover,
                                                          ),
                                                  ),
                                                ),
                                                currentContentItem[
                                                            'contentType'] ==
                                                        'Audio'
                                                    ? Image.asset(
                                                        'assets/icons/playMusic.png',
                                                        scale: 1.5,
                                                      )
                                                    : Image.asset(
                                                        'assets/icons/playVideo.png',
                                                        scale: 1.5,
                                                      ),
                                                Positioned(
                                                  top: 10,
                                                  left: 10,
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(40),
                                                        color: appColorYellow),
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 8,
                                                          vertical: 3),
                                                      child: Text(
                                                        getGradeName(
                                                            currentContentItem[
                                                                'classId']['_id']),
                                                        style: setTextStyle(10,
                                                            FontWeight.w500),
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
                                                            BorderRadius
                                                                .circular(40),
                                                        color: appColorSkyBlue),
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 8,
                                                          vertical: 3),
                                                      child: Text(
                                                        getSubjectName(
                                                            currentContentItem[
                                                                'subjectId']),
                                                        style: setTextStyle(10,
                                                            FontWeight.w500),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                left: 12, top: 5, bottom: 5),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        currentContentItem[
                                                            'title'],
                                                        maxLines: 2,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: setTextStyle(
                                                            12,
                                                            FontWeight.w500,
                                                            appColorBlack
                                                                .withOpacity(
                                                                    .80)),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 10),
                                                    IconButton(
                                                        visualDensity:
                                                            const VisualDensity(
                                                                horizontal: -4),
                                                        onPressed: () {
                                                          showModalBottomSheet(
                                                              isScrollControlled:
                                                                  true,
                                                              backgroundColor:
                                                                  Colors.white,
                                                              context: context,
                                                              builder: (context) =>
                                                                  DashboardContentMoreOptions(
                                                                      contentItem:
                                                                          currentContentItem));
                                                        },
                                                        icon: const Icon(Icons
                                                            .more_vert_rounded))
                                                  ],
                                                ),
                                                const SizedBox(height: 5),
                                                Flexible(
                                                  child: Text(
                                                    currentContentItem[
                                                        'description'],
                                                    style: setTextStyle(
                                                        12, FontWeight.w400),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                          },
                        ),
                      ):
                      const SizedBox.shrink(),
                    ],
                  ),
                )
              )
          ),
          bottomSheet: value.getBottomPlayerVisibilityStatus?
          const DraggableBottomSheet():
          const SizedBox.shrink(),
        ):
        Center(
          child: getCircularProgressIndicator(),
        );
      },
    );

  }

  castScreen() {
    debugPrint('cast');
    showDialog(context: context, builder: (context) {
      return AlertDialog(
        title: Text('Cast'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CastMedia()
          ],
        ),
      );
    });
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

  searchFunction() async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    var json = sharedPreferences.getString(Constants.searchHistory);
    openSearch(json);
  }

  openSearch(json) {
    showSearch(
      context: context,
      delegate: MediaSearchDelegate(
          searchHistory: json == null? <String>[]:convert.jsonDecode(json!),
      ),
    );
  }

}
