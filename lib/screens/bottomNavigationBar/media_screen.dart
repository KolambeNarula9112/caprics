import 'dart:ui';

import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/models/subjectModels/school_admin_subject_model.dart';
import 'package:caprics/screens/media/playlist_details.dart';
import 'package:caprics/screens/media/view_all_playlists.dart';
import 'package:caprics/screens/media/view_all_recent_viewed_media.dart';
import 'package:caprics/services/media/recentContent/create_content_viewlog.dart';
import 'package:caprics/stateManagementProviders/media/recent_viewed_content_provider.dart';
import 'package:caprics/widgets/bottomSheets/media/cast_media.dart';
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
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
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
  List<String> uniqueTags = [], selectedTags = [], uniqueGrades = [], uniqueContentCategory = [];
  List<Map<String, bool>> gradesInFetchedContent = [];
  List<List> contentCategories = [];
  List<DashboardContentModel> content =[];
  List<DashboardContentModel> filteredContent =[];

  late List<GradeModel> grades;
  late List<SchoolAdminSubjectModel> subjects;
  late Future<List<RecentViewedContentModel>> recentViewedContentFuture;
  DashboardContentPaginationDataModel? dashboardContentPaginationData;
  bool fetchingContent = true;
  int page = 1;

  bool gradesFetched = false,
      subjectsFetched = false,
      dataFetched = false,
      failedToGetData = false,
      atLeastOneGradeSelected = false,
      atLeastOneContentCategorySelected = false;

  @override
  void initState() {
    super.initState();
    Provider.of<RecentViewedContentProvider>(context, listen: false).getRecentViewedContent();
    recentViewedContentFuture = getRecentViewedContentLog();
    Provider.of<GetAllPlaylistProvider>(context, listen: false).getPlaylists();
    getGrades().then((allGrades) {
      grades = allGrades;
      gradesFetched = true;
      initializeData();
      if(mounted) {
        setState(() {});
      }
    });


    getSchoolAdminSubjectsByBranchId().then((value) {
      subjects = value;
      subjectsFetched = true;
      if(mounted) {
        setState(() {});
      }
    });
  }

  initializeData({List<Map<String, bool>> selectedGrades = const []}) {
    // setState(() {
    //   fetchingContent = true;
    // });
    getMediaDashboardContent(grades, page: page, selectedGrades: selectedGrades).then((value) {
      if(value != 'failed') {
        page++;
        dashboardContentPaginationData = value[1];
        content = [...content, ...value[0]];
        filteredContent = [...filteredContent, ...value[0]];
        for(var grade in grades) {
          if(!uniqueGrades.contains(grade.gradeId)) {
            uniqueGrades.add(grade.gradeId);
            gradesInFetchedContent.add({grade.gradeId: false});
          }
        }
        for(DashboardContentModel item in value[0]) {
          // if(item.classId.isNotEmpty) {
          //   for(var grade in item.classId) {
          //     if(!uniqueGrades.contains(grade.id)) {
          //       uniqueGrades.add(grade.id!);
          //       gradesInFetchedContent.add({grade.id!: false});
          //     }
          //   }
          // }
          if(item.contentCategory != null) {
            if(!uniqueContentCategory.contains(item.contentCategory?.id)) {
              uniqueContentCategory.add(item.contentCategory!.id!);
              contentCategories.add([item.contentCategory!.id!, item.contentCategory!.name!, false]);
            }
          }

          for(var tag in (item.tags ?? [])) {
            if(!uniqueTags.contains(tag)) {
              uniqueTags.add(tag);
              tagList.add({tag: false});
            }
          }
        }
        debugPrint('!!!!!! $contentCategories');
        filterContent();
        dataFetched = true;
        if(mounted) {
          setState(() {});
        }
      } else {
        failedToGetData = true;
        dataFetched = true;
        if(mounted) {
          setState(() {});
        }
      }
      // setState(() {
      //   fetchingContent = false;
      // });
    });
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

  getSubjectColorCode(subjectId) {
    for(var subject in subjects) {
      if(subject.id == subjectId){
        return subject.colorCode;
      }
    }
    return '274e13';
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<FloatingPlayerWidgetProvider, GetAllPlaylistProvider>(
        builder: (context, floatingPlayer, allPlaylists, child) {
        return  dataFetched?
        Scaffold(
          backgroundColor: Colors.white,
          appBar: floatingPlayer.heightOfBottomSheet == MediaQuery.of(context).size.height?
          AppBar(
            toolbarHeight: 0,
          ):
          getBackButtonAppBar(
              context, 'Media',
              filter: true,
              filterFunction: filterBottomSheet,
              cast: floatingPlayer.getBottomPlayerVisibilityStatus,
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
                      if(!failedToGetData && tagList.isNotEmpty)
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
                                          tag[tag.keys.first] = !tag[tag.keys.first]!;
                                          filterContent();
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
                        )
                      else if(failedToGetData)
                        Center(child: Text('Failed to fetch tags!', style: setTextStyle(14, FontWeight.w500),),),
                      Consumer<RecentViewedContentProvider>(
                          builder: (context, value, child) {
                            List<RecentViewedContentModel> recentViewedContent = value.recentViewedContent;

                            return recentViewedContent.isNotEmpty?
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 15, bottom: 10),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Continue for ${Constants.userName}',
                                        style: setTextStyle(15, FontWeight.w600),
                                      ),
                                      InkWell(
                                        onTap: () {
                                            nextScreen(
                                                context,
                                                ViewAllRecentViewedMedia(recentViewedContent: recentViewedContent)
                                            );
                                          },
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
                                      return (contentItem.contentId!=null )?
                                      Padding(
                                        padding: const EdgeInsets.only(left: 10, right: 5, top: 10, bottom: 10),
                                        child: GestureDetector(
                                          onTap: () {
                                            if(contentItem.contentId != null) {
                                              floatingPlayer.setBottomPlayerVisibilityStatus(true);
                                              floatingPlayer.flushQueue(true);
                                              floatingPlayer.addContentInQueue(contentItem.contentId!);
                                              floatingPlayer.setHeightOfBottomSheet(MediaQuery.of(context).size.height);
                                              createContentViewLog(context, contentItem.contentId!.id!, DateTime.now());
                                            } else {
                                              showSnackbar(context, 'Could not fetch details.');
                                            }

                                          },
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
                                                        (contentItem.contentId?.thumbnail?.fileName ?? '').contains('s3')?
                                                        (contentItem.contentId?.thumbnail?.fileName ?? ''):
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
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Playlists', style: setTextStyle(15, FontWeight.w600),),
                            if(allPlaylists.playListGetter!.playlist!.isNotEmpty)
                              InkWell(
                                onTap: () {
                                  nextScreen(context, ViewAllPlaylists(playlist: allPlaylists.playListGetter?.playlist ?? []));
                                },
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
                                  if (allPlaylists.playListGetter!.playlist!.isEmpty)
                                    SizedBox(
                                      height: 100,
                                      child: Center(
                                        child: Text(
                                          'Create a new playlist!',
                                          style: setTextStyle(15, FontWeight.w600),
                                        ),
                                      ),
                                    )
                                  else if(allPlaylists.playListGetter!.playlist!.isNotEmpty)
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: allPlaylists
                                            .playListGetter!.playlist!
                                            .map((e) {
                                              final playListItem = e;
                                              if(playListItem.contents!.isNotEmpty) {
                                                return SizedBox(
                                                  width: 150,
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(left: 5, right: 5, top: 10, bottom: 0),
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        if(playListItem.contents!.isNotEmpty) {
                                                          nextScreen(context, PlaylistDetails(playlist: playListItem));
                                                        } else {
                                                          showSnackbar(context, 'The playlist is empty. Add content!');
                                                        }
                                                      },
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
                                                                  height: 100,
                                                                  width: 130,
                                                                  // clipBehavior: Clip.antiAlias,
                                                                  decoration: BoxDecoration(
                                                                    color: appColorYellow.withOpacity(.80),
                                                                    borderRadius:
                                                                    const BorderRadius.all(Radius.circular(12)),
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                  width: 150,
                                                                  height: 100,
                                                                  clipBehavior: Clip.antiAlias,
                                                                  decoration: const BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(12)),),
                                                                  child: (playListItem.contents!.isNotEmpty) ?
                                                                  (playListItem.contents?[0].thumbnail?.fileName != null ?
                                                                  Image.network(
                                                                      (playListItem.contents![0].thumbnail!.fileName!).contains('s3')?
                                                                      (playListItem.contents![0].thumbnail!.fileName!):
                                                                      Constants.capricsUploadsAPI + (playListItem.contents![0].thumbnail!.fileName!),
                                                                      fit: BoxFit.cover
                                                                  ) :
                                                                  Image.asset('assets/images/media1.png',fit: BoxFit.cover)) :
                                                                  Image.asset('assets/images/media1.png',fit: BoxFit.cover)
                                                              ),
                                                              Positioned(
                                                                top: 0,
                                                                bottom: 0,
                                                                child: Container(
                                                                  width: 140,
                                                                  // height: 70,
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
                                                                Flexible(
                                                                  child: Text(
                                                                    '${playListItem.playlistName}',
                                                                    style: setTextStyle(12, FontWeight.w500),
                                                                    softWrap: true,
                                                                    maxLines: 2,
                                                                    overflow: TextOverflow.ellipsis,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              } else {
                                                return const SizedBox.shrink();
                                              }
                                        })
                                            .toList(),
                                      ),
                                    )
                                  // SizedBox(
                                    //   height: 160,
                                    //   child: ListView.builder(
                                    //       shrinkWrap: true,
                                    //       scrollDirection: Axis.horizontal,
                                    //       itemCount: allPlaylists.playListGetter!.playlist?.length,
                                    //       itemExtent: 150,
                                    //       itemBuilder: (context, index) {
                                    //         final playListItem = allPlaylists.playListGetter!.playlist?[index];
                                    //         if(playListItem!.contents != null){
                                    //           return
                                    //         }
                                    //         else{
                                    //           return Center(
                                    //               child: Text(
                                    //                 'PlayList is Empty',
                                    //                 style: setTextStyle(15, FontWeight.w600),
                                    //               )
                                    //           );
                                    //         }
                                    //       }),
                                    // )
                                  else
                                    const SizedBox(),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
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
                      failedToGetData?
                      Center(child: Text('Failed to fetch content!', style: setTextStyle(14, FontWeight.w500),),):
                      (subjectsFetched && gradesFetched)?
                      (
                          filteredContent.isEmpty?
                          Center(child: Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: Text('No Content Found!', style: setTextStyle(20, FontWeight.w500)),
                          )):
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Column(
                              children: [
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: filteredContent.length,
                                  itemExtent: 220,
                                  itemBuilder: (context, index) {
                                    DashboardContentModel currentContentItem = filteredContent[index];
                                    return GestureDetector(
                                      onTap: () {
                                        floatingPlayer.setBottomPlayerVisibilityStatus(true);
                                        floatingPlayer.flushQueue(true);
                                        floatingPlayer.addContentInQueue(currentContentItem);
                                        floatingPlayer.setHeightOfBottomSheet(MediaQuery.of(context).size.height);
                                        createContentViewLog(context, currentContentItem.id!, DateTime.now());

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
                                                      borderRadius: BorderRadius.circular(10),
                                                      child: (currentContentItem.thumbnail != null && currentContentItem.thumbnail?.fileName != null) ?
                                                      Image.network(
                                                        currentContentItem.thumbnail!.fileName!.contains('s3')?
                                                        currentContentItem.thumbnail!.fileName!:
                                                        Constants.capricsUploadsAPI + currentContentItem.thumbnail!.fileName!,
                                                        fit: BoxFit.cover,
                                                      ) :
                                                      Image.asset(
                                                        'assets/images/media1.png',
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                  currentContentItem.contentType == 'Audio' ?
                                                  Image.asset(
                                                    'assets/icons/playMusic.png',
                                                    scale: 1.5,
                                                  ) :
                                                  Image.asset(
                                                    'assets/icons/playVideo.png',
                                                    scale: 1.5,
                                                  ),
                                                  Positioned(
                                                    top: 10,
                                                    left: 10,
                                                    child: Wrap(
                                                        children: currentContentItem.classId.map((e) =>
                                                            Container(
                                                              decoration: BoxDecoration(
                                                                  borderRadius: BorderRadius.circular(40),
                                                                  color: appColorYellow
                                                              ),
                                                              child: Padding(
                                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                                                child: Text(
                                                                  getGradeName(e.id),
                                                                  style: setTextStyle(10, FontWeight.w500),
                                                                ),
                                                              ),
                                                            )
                                                        ).toList()
                                                    ),
                                                  ),
                                                  Positioned(
                                                      bottom: 10,
                                                      left: 10,
                                                      child: Wrap(
                                                          children: currentContentItem.subjectId.map((e) =>
                                                              Container(
                                                                decoration: BoxDecoration(
                                                                    borderRadius: BorderRadius.circular(40),
                                                                    color: getColorFromHexString(getSubjectColorCode(e.id))
                                                                ),
                                                                child: Padding(
                                                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                                                  child: Text(
                                                                    getSubjectName(e.id),
                                                                    style: setTextStyle(10, FontWeight.w500),
                                                                  ),
                                                                ),
                                                              )
                                                          ).toList()

                                                      )

                                                  ),
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(left: 12, top: 5, bottom: 5),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Flexible(
                                                        child: Text(
                                                          currentContentItem.title!,
                                                          maxLines: 2,
                                                          overflow: TextOverflow.ellipsis,
                                                          style: setTextStyle(15, FontWeight.w600),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 10),
                                                      IconButton(
                                                          visualDensity: const VisualDensity(horizontal: -4),
                                                          onPressed: () {
                                                            showModalBottomSheet(
                                                                isScrollControlled: true,
                                                                backgroundColor: Colors.white,
                                                                context: context,
                                                                builder: (context) => DashboardContentMoreOptions(contentItem: currentContentItem));
                                                          },
                                                          icon: const Icon(Icons.more_vert_rounded))
                                                    ],
                                                  ),
                                                  const SizedBox(height: 5),
                                                  Flexible(
                                                    child: Text(
                                                      currentContentItem.description!,
                                                      style: setTextStyle(12, FontWeight.w400),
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
                                if(dashboardContentPaginationData!.pages >= page && filteredContent.isNotEmpty)
                                  GestureDetector(
                                      onTap: () {
                                        initializeData(selectedGrades: gradesInFetchedContent);
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Container(
                                            decoration: BoxDecoration(
                                                color: Colors.black,
                                                borderRadius: BorderRadius.circular(4)
                                            ),
                                            padding: const EdgeInsets.all(4),
                                            child: Text('View More', style: setTextStyle(12, FontWeight.w600, Colors.white),)
                                        ),
                                      )
                                  )
                              ],
                            ),
                          )
                      ):
                      const SizedBox.shrink(),
                    ],
                  ),
                )
              )
          ),
          bottomSheet: floatingPlayer.getBottomPlayerVisibilityStatus?
          const DraggableBottomSheet():
          const SizedBox.shrink(),
        ):
        Center(
          child: getCircularProgressIndicator(),
        );
      },
    );

  }

  filterContent() async {
    filteredContent = [];
    for(var tag in tagList) {
      if(!selectedTags.contains(tag.keys.first) && tag.values.first) {
        selectedTags.add(tag.keys.first);
      }
      else if(selectedTags.contains(tag.keys.first) && !tag.values.first) {
        selectedTags.remove(tag.keys.first);
      }
      if(selectedTags.isNotEmpty) {
        filteredContent = content.where((item) {
          bool addOrNot = false, gradeFilter = false, categoryFilter = false;
          for(var tag in tagList) {
            if(tag.values.first && (item.tags ?? []).contains(tag.keys.first)) {
              addOrNot = true;
              break;
            }
          }
          if(atLeastOneGradeSelected) {
            for(var gradeIdGrade in item.classId) {
              for(var grade in gradesInFetchedContent) {
                if(grade.keys.first == gradeIdGrade.id && grade.values.first) {
                  gradeFilter = true;
                  break;
                }
              }
              if(gradeFilter) {
                break;
              }
            }
          } else {
            gradeFilter = true;
          }
          if(atLeastOneContentCategorySelected) {
            for(var content in contentCategories) {
              if(item.contentCategory != null) {
                if(content[2] && content[0] == item.contentCategory?.id) {
                  categoryFilter = true;
                  break;
                }
              }
            }
          }
          else {
            categoryFilter = true;
          }

          return (addOrNot && gradeFilter && categoryFilter);
        }).toList();
      }
      else {
        filteredContent = content.where((item) {
          bool gradeFilter = false, categoryFilter = false;
          if(atLeastOneGradeSelected) {
            // debugPrint('atleast one grade selected if');
            for(var gradeIdGrade in item.classId) {
              for(var grade in gradesInFetchedContent) {
                if(grade.keys.first == gradeIdGrade.id && grade.values.first) {
                  gradeFilter = true;
                  break;
                }
              }
              if(gradeFilter) {
                break;
              }
            }
          } else {
            gradeFilter = true;
          }
          if(atLeastOneContentCategorySelected) {
            debugPrint('atleast one category selected if');
            for(var content in contentCategories) {
              if(item.contentCategory != null) {
                if(content[2] && content[0] == item.contentCategory?.id) {
                  debugPrint('atleast one category selected if 2');
                  categoryFilter = true;
                  break;
                }
              }
            }
          }
          else {
            categoryFilter = true;
          }

          return (gradeFilter && categoryFilter);
        }).toList();
      }
      if(mounted) {
        setState(() {});
      }
    }
  }

  castScreen() {
    debugPrint('cast');
    showDialog(context: context, builder: (context) {
      return const AlertDialog(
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
    List<Map<String, bool>> tempGradesInFetchedContent = List.generate(gradesInFetchedContent.length, (index) {
      return Map.from(gradesInFetchedContent[index]);
    });
    List<List> tempContentCategories = List.generate(contentCategories.length, (index) {
      return List.from(contentCategories[index]);
    });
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
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: SvgPicture.asset(
                                  'assets/icons/backArrow.svg',
                                  height: 18,
                                ),
                              ),
                              Text(
                                'Filter',
                                style: setTextStyle(20, FontWeight.w600),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Divider(),
                    Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text('Class',style: setTextStyle(20, FontWeight.w600),),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 10,
                        children: tempGradesInFetchedContent.map((e) {
                          Map<String, bool> currentGrade = e;
                          return GestureDetector(
                            onTap: (){
                              setState(() {
                                currentGrade[currentGrade.keys.first] = !currentGrade[currentGrade.keys.first]!;
                              });
                            },
                            child: Container(
                                decoration: BoxDecoration(
                                    color: currentGrade.values.first
                                        ? appColorYellow
                                        : appColorYellow.withOpacity(.20),
                                    border: Border.all(color: appColorYellow, width: 1),
                                    borderRadius: BorderRadius.circular(10)
                                ),
                                padding: const EdgeInsets.all(10),
                                child: Text(getGradeName(currentGrade.keys.first), style: setTextStyle(12, FontWeight.w500),)
                            ),
                          );
                        }).toList(),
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
                          for (int i = 0; i < tempContentCategories.length; i++)
                            Row(
                              children: [
                                Checkbox(
                                    value: tempContentCategories[i][2],
                                    activeColor: appColorYellow,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5),),
                                    materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                    visualDensity:
                                    const VisualDensity(horizontal: -4.0),
                                    onChanged: (val) {
                                      setState(() {
                                        tempContentCategories[i][2] = val!;
                                      });
                                    },
                                ),
                                const SizedBox(width: 10,),
                                Text(
                                  tempContentCategories[i][1],
                                  style: setTextStyle(17, FontWeight.w500),
                                )
                              ],
                            )
                        ],
                      ),
                    ),
                    bottomSheetsButton(context, 'Apply', () async{
                      contentCategories = tempContentCategories;
                      gradesInFetchedContent = tempGradesInFetchedContent;
                      atLeastOneGradeSelected = false;
                      atLeastOneContentCategorySelected = false;
                      for(var grade in gradesInFetchedContent) {
                        if(grade.values.first) {
                          atLeastOneGradeSelected = true;
                          break;
                        }
                      }
                      for(var contentCategory in contentCategories) {
                        if(contentCategory[2]) {
                          atLeastOneContentCategorySelected = true;
                          break;
                        }
                      }
                      page = 1;
                      content = [];
                      filteredContent = [];
                      if(atLeastOneGradeSelected) {
                        await initializeData(selectedGrades: gradesInFetchedContent);
                      } else {
                        await initializeData();
                      }
                      await filterContent();
                      popScreen(context);
                    }),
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
    List<DashboardContentModel> content1 = [...content];
    showSearch(
      context: context,
      delegate: MediaSearchDelegate(
          searchHistory: json == null? <String>[]:convert.jsonDecode(json!),
          content: content1,
          grades: grades,
          subjects: subjects
      ),
    );
  }

}
