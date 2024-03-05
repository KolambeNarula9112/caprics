import 'package:caprics/colors/colors.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/search_delegate_app_bar_theme.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert' as convert;
import 'package:speech_to_text/speech_to_text.dart';

class MediaSearchDelegate extends SearchDelegate {

  List searchHistory = [];
  final SpeechToText _speechToText = SpeechToText();
  bool speechEnabled = false;
  String speechText = '';

  MediaSearchDelegate({required this.searchHistory});


  initSpeech() async {
    speechEnabled = await _speechToText.initialize();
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

    List resultList = [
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

    return ListView.builder(
        shrinkWrap: true,
        itemCount: resultList.length,
        itemExtent: 220,
        itemBuilder: (context, index) {
          final gradeItem = resultList[index];
          return Card(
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
                          child: Image.asset(gradeItem['titleImage'],fit: BoxFit.cover,),
                        ),
                      ),
                      Image.asset(gradeItem['soundImage'], scale: 1.5,),
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              color: appColorYellow
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            child: Text('Grade', style: setTextStyle(10, FontWeight.w500),),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        left: 10,
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              color: appColorSkyBlue
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            child: Text('Math', style: setTextStyle(10, FontWeight.w500),),
                          ),
                        ),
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
                            Flexible(child: Text('Poem on my school | My Pride | Proficient Poet', maxLines: 2, overflow: TextOverflow.ellipsis, style: setTextStyle(12, FontWeight.w500,appColorBlack.withOpacity(.80)),)),
                            const SizedBox(width: 10,),
                            InkWell(
                                onTap: (){
                                //  menuBottomSheet();
                                },
                                child: const Icon(Icons.more_vert_rounded)),
                          ],
                        ),
                        const SizedBox(height: 5,),
                        Flexible(child: Text('Lorem ipsum dolor sit amet consecrate Lorem ipsum dolor sit amet consectetur.', style: setTextStyle(12, FontWeight.w400))),
                      ]
                  ),
                ),
              ],
            ),
          );
        });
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