import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/models/subjectModels/school_admin_subject_model.dart';
import 'package:caprics/services/media/recentContent/create_content_viewlog.dart';
import 'package:caprics/stateManagementProviders/media/get_all_playlist_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/bottomSheets/media/draggable_bottom_sheet.dart';
import 'package:caprics/widgets/search_delegate_app_bar_theme.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert' as convert;
import 'package:speech_to_text/speech_to_text.dart';

import '../../stateManagementProviders/profile/floating_player_widget_provider.dart';

class MediaSearchDelegate extends SearchDelegate {

  List searchHistory = [];
  List<DashboardContentModel> content;
  List<DashboardContentModel> filteredContent = [];
  List<GradeModel> grades;
  List<SchoolAdminSubjectModel> subjects;

  final SpeechToText _speechToText = SpeechToText();
  bool speechEnabled = false;
  String speechText = '';

  MediaSearchDelegate({required this.searchHistory, required this.content, required this.grades, required this.subjects});


  initSpeech() async {
    speechEnabled = await _speechToText.initialize();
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

  getSearchHistory() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    var jsonSearchHistory = sharedPreferences.getString(Constants.searchHistory);
    searchHistory = convert.jsonDecode(jsonSearchHistory!);
  }

  setSearchHistory() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString(Constants.searchHistory, convert.jsonEncode(searchHistory));
  }

  @override
  ThemeData appBarTheme(BuildContext context) {
    return searchDelegateAppBarTheme;
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if(query.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(left: 4),
          child: IconButton(
              onPressed: () {
                query = '';
                showSuggestions(context);
              },
              visualDensity: VisualDensity(horizontal: -4,),
              icon: const Icon(Icons.close, color: Colors.black,)
          ),
        ),
      StatefulBuilder(
        builder: (context, setState) {

          onSpeechResult(result) {
            debugPrint('Speech Text1: $speechText');
            speechText = '${result.recognizedWords}';
            debugPrint('Speech Text2: $speechText');
            if(speechText.isNotEmpty) {
              query = speechText;
              if(_speechToText.isNotListening) {
                showResults(context);
              }
            }
            setState(() {});
          }

          startListening() async {
            await _speechToText.listen(onResult: onSpeechResult);
            setState(() {});
            debugPrint('listening');
          }

          stopListening() async {
            await _speechToText.stop();
            setState(() {});
            debugPrint('stopped listening');
          }

          return IconButton(
            onPressed:
              _speechToText.isListening?
              stopListening: startListening,
            icon: Image.asset(
              'assets/icons/mic.png',
              height: 20,
            ),
          );
        }
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: (){
        close(context, '');
      },
      icon: SvgPicture.asset(
        'assets/icons/backArrow.svg',
        height: 18,
      ),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    int foundIndex = -1;
    bool containsIgnoreCase = searchHistory.any((element) {
      foundIndex = searchHistory.indexOf(element);
      return element.toLowerCase().contains(query.toLowerCase());
    });

    if(query.isNotEmpty) {
      if(containsIgnoreCase && foundIndex != -1) {
        searchHistory.removeAt(foundIndex);
      }
      searchHistory.add(query);
      if(searchHistory.length > 10) {
        searchHistory.removeAt(0);
      }
      setSearchHistory();
    }

    filteredContent = [...content];


    filteredContent.removeWhere((element) {
      return !(element.title?.toLowerCase().contains(query.toLowerCase()) ?? false);
    });


    return filteredContent.isNotEmpty?
    Consumer2<FloatingPlayerWidgetProvider, GetAllPlaylistProvider>(
        builder: (context, value, allPlaylists, child) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(toolbarHeight: 0),
            body: SafeArea(
              child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: filteredContent.length,
                  itemExtent: 220,
                  itemBuilder: (context, index) {
                    DashboardContentModel contentItem = filteredContent[index];
                    return GestureDetector(
                      onTap: () {
                        value.setBottomPlayerVisibilityStatus(true);
                        value.flushQueue(true);
                        value.addContentInQueue(contentItem);
                        value.setHeightOfBottomSheet(MediaQuery.of(context).size.height);
                        createContentViewLog(context, contentItem.id!, DateTime.now());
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
                                    padding: const EdgeInsets.all(0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: contentItem.thumbnail == null?
                                      Image.asset('assets/images/media1.png', fit: BoxFit.cover):
                                      Image.network(Constants.capricsUploadsAPI + contentItem.thumbnail!.fileName! ,fit: BoxFit.cover,),
                                    ),
                                  ),
                                  contentItem.contentType == 'Audio'?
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
                                      children: contentItem.classId.map((e) => Container(
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(40),
                                            color: appColorYellow
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                          child: Text(getGradeName(e.id), style: setTextStyle(10, FontWeight.w500),),
                                        ),
                                      ),
                                      ).toList(),
                                    )
                                  ),
                                  Positioned(
                                    bottom: 10,
                                    left: 10,
                                    child: Wrap(
                                      children: contentItem.subjectId.map((e) => Container(
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(40),
                                            color: getColorFromHexString(getSubjectColorCode(e.id))
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                          child: Text(getSubjectName(e.id), style: setTextStyle(10, FontWeight.w500),),
                                        ),
                                      ),
                                      ).toList(),
                                    )

                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                              child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                            child: Text(
                                              contentItem.title ?? 'Title',
                                              maxLines: 2, overflow: TextOverflow.ellipsis,
                                              style: setTextStyle(12, FontWeight.w500,appColorBlack.withOpacity(.80)),
                                            )
                                        ),
                                        const SizedBox(width: 10,),
                                        // InkWell(
                                        //     onTap: (){
                                        //     },
                                        //     child: const Icon(Icons.more_vert_rounded)),
                                      ],
                                    ),
                                    const SizedBox(height: 5,),
                                    Flexible(child: Text(
                                        contentItem.description ?? 'description',
                                        style: setTextStyle(12, FontWeight.w400))),
                                  ]
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
            ),
            bottomSheet: value.getBottomPlayerVisibilityStatus?
            const DraggableBottomSheet():
            const SizedBox.shrink(),
          );
        }
      ):
      Center(child: Text('No content found!', style: setTextStyle(14, FontWeight.w500)));
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    List suggestions = searchHistory.where((search) => (search.toString().toLowerCase()).contains(query.toLowerCase()) ).toList();
    suggestions = suggestions.reversed.toList();
    initSpeech();
    debugPrint('speech enabled: $speechEnabled');
    return StatefulBuilder(
      builder: (context, setState) {
        return ListView.builder(
          itemCount: suggestions.length,
          shrinkWrap: true,
          itemExtent: 45,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: InkWell(
                onTap: (){
                  query = suggestions[index];
                  showResults(context);
                },
                child: Row(
                  children: [
                    Image.asset('assets/icons/clock.png',height: 20,color: Colors.black,),
                    const SizedBox(width: 15,),
                    Text(suggestions[index], style: setTextStyle(18, FontWeight.w500),),
                    const Spacer(),
                    IconButton(
                        onPressed: () {
                          searchHistory.remove(suggestions[index]);
                          suggestions.removeAt(index);
                          setSearchHistory();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close)
                    )
                    // InkWell(
                    //     onTap: () {
                    //
                    //     },
                    //     child: const Icon(Icons.close)
                    // )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

}