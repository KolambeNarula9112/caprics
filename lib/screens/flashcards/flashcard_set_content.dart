
import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/stateManagementProviders/media/flashcard_provider.dart';
import 'package:caprics/models/flashcard_models.dart';

import '../../widgets/text_style_widgets.dart';
import 'flashcard_image.dart';
import 'flashcard_slide.dart';
import 'flashcard_video.dart';

class FlashcardSetContentScreen extends StatefulWidget {
  const FlashcardSetContentScreen({Key? key, required this.flashcardSetId}) : super(key: key);

  final String flashcardSetId;

  @override
  State<FlashcardSetContentScreen> createState() => _FlashcardSetContentScreenState();
}

class _FlashcardSetContentScreenState extends State<FlashcardSetContentScreen> with SingleTickerProviderStateMixin{

  final PageController _controller = PageController();

  ValueNotifier<int> flashcardIndex = ValueNotifier<int>(0);

  final AudioPlayer _audioPlayer = AudioPlayer();

  List<FlashcardModel> flashcards = <FlashcardModel>[];

  int length = 0;

  bool? isPortraitMode;

  final ValueNotifier<bool?> _autoPlaying = ValueNotifier<bool?>(null);

  // _toggleAutoPlay([bool? k]){
  //   if (k!= null){
  //     _autoPlaying.value = k;
  //   } else{
  //     _autoPlaying.value = !_autoPlaying.value!;
  //   }
  // }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final flashcardProvider = context.read<FlashcardProvider>();
      if (flashcardProvider.flashcardSets == null || flashcardProvider.flashcardSets!.isEmpty){
        flashcardProvider.fetchFlashcardSets();
      }
    });

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    if (!isPortraitMode!){
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp,]);
    }
    // context.read<FlashcardProvider>().setFlashcardIndex(null);
    // context.read<FlashcardProvider>().initFlipped(0);
    super.dispose();
  }

  void _nextPage() {
    if (flashcardIndex.value < length - 1) {
        flashcardIndex.value = flashcardIndex.value + 1;
    } else {
        flashcardIndex.value = 0;
    }
    context.read<FlashcardProvider>().setFlashcardIndex(flashcardIndex.value);
    _controller.animateToPage(
      flashcardIndex.value,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _previousPage() {
    if (flashcardIndex.value > 0) {
        flashcardIndex.value = flashcardIndex.value-1;
    }
    else{
        flashcardIndex.value = length - 1;
    }
    context.read<FlashcardProvider>().setFlashcardIndex(flashcardIndex.value);
    _controller.animateToPage(
      flashcardIndex.value,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  Timer? timer;

  _startAutoPlay()async {
    _autoPlaying.value = true;
    final provider = context.read<FlashcardProvider>();
    print('(_autoPlaying.value!) : ${(_autoPlaying.value)}');
    try{
        while(_autoPlaying.value!){
          print('provider.isCurrentFlashcardFlipped! : ${provider.isCurrentFlashcardFlipped!}');
          if(!provider.isCurrentFlashcardFlipped!){
            print('provider.flashcardIndex! : ${provider.flashcardIndex!}');
            print('SLEEPING FOR : ${flashcards[provider.flashcardIndex!].front.duration}');

            sleep(Duration(seconds: 3,)); /*flashcards[provider.flashcardIndex!].front.duration*//*));*/
            context.read<FlashcardProvider>().toggleFlip();
            setState((){});

            // timer = Timer(Duration(seconds: flashcards[provider.flashcardIndex!].front.duration), (){
            //   context.read<FlashcardProvider>().toggleFlip();
            //   setState((){});
            // });
          } else {
            print('BACK provider.flashcardIndex! : ${provider.flashcardIndex!}');
            print('SLEEPING FOR : ${flashcards[provider.flashcardIndex!].back.duration}');



          sleep(Duration(seconds: 3,));/*flashcards[provider.flashcardIndex!].back.duration*//*));*/
          if(provider.flashcardIndex! == length - 1){
            _autoPlaying.value = false;
          } else {
            _nextPage();
          }

            // timer = Timer(Duration(seconds: flashcards[provider.flashcardIndex!].back.duration), (){
            //   if(provider.flashcardIndex! == length - 1){
            //     _autoPlaying.value = false;
            //   } else {
            //     _nextPage();
            //   }
            // });
          }
        }
    } catch(e){
      print('Exception in AutoPlay: $e');
    }
  }

  //recursive
  _autoplay2({bool autoplaystart = true})async{
    if (autoplaystart){
      _autoPlaying.value = true;
    }
    final provider = context.read<FlashcardProvider>();
    try{
      if(_autoPlaying.value!){
        Future.delayed(
            const Duration(seconds: 3),
                (){
              if(!provider.isCurrentFlashcardFlipped!){
                context.read<FlashcardProvider>().toggleFlip();
                setState((){});
              } else {
                if(provider.flashcardIndex! == length - 1){
                  _autoPlaying.value = false;
                } else {
                  _nextPage();
                }
              }
              if (!(provider.flashcardIndex == length && provider.isCurrentFlashcardFlipped!)){
                _autoplay2(autoplaystart: false);
              } else{
                _autoPlaying.value = false;
              }
            }
        );
      }
    } catch(e){
      print('Exception in Recursive AutoPlay: $e');
    }
  }

  _stopAutoPlay(){
    _autoPlaying.value = false;
    if(timer!.isActive){
      timer!.cancel();
    }
  }

  // late final List<GlobalKey<FlashcardSlideState>> _cardKeys;

  void setOrientation(){
    if (!isPortraitMode!){
      SystemChrome.setPreferredOrientations(
          [
            DeviceOrientation.landscapeLeft,
            DeviceOrientation.landscapeRight
          ]
      );
    }
  }

  // flipcard(int i){
  //   _cardKeys[i].currentState?.flip();
  // }

  @override
  Widget build(BuildContext context) {
    final flashcardSetProvider = context.select<FlashcardProvider, FlashcardSetModel?>((provider) {
      if (provider.flashcardCategories == null || provider.flashcardCategories!.isEmpty){
        return null;
      }
      if (provider.flashcardSets!.any((flashcardSet) => flashcardSet.id == widget.flashcardSetId)){
        return provider.flashcardSets!.firstWhere((flashcardSet) {
          if (flashcardSet.id == widget.flashcardSetId){

            length = flashcardSet.flashcards.length;
            // _cardKeys = List.generate(length, (index) => GlobalKey<FlashcardSlideState>());

            if (isPortraitMode == null){
              isPortraitMode = flashcardSet.isPortrait;
              if (isPortraitMode!){
                setOrientation();
              }
            }
            if (flashcardSet.flashcards.isNotEmpty){
              _autoPlaying.value = false;
              flashcards = flashcardSet.flashcards;
            }
            return true;
          }
          return false;
        });
      }
      return null;
    });

    if(flashcardSetProvider == null){
      return const Scaffold(
        body: Center(
          child: Text('Flashcard Set Not Found!!!'),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(flashcardSetProvider.title),
        titleTextStyle : setTextStyle(19, FontWeight.w700),
        actions: [
          IconButton(
            onPressed: (){
              // flipcard(context.read<FlashcardProvider>().flashcardIndex!);
              context.read<FlashcardProvider>().toggleFlip();
              setState((){});
              // context.read<FlashcardProvider>().nl();
            },
            icon: Icon(Icons.flip)
          ),
          ValueListenableBuilder<bool?>(
            valueListenable: _autoPlaying,
            builder: (context, autoPlayValue, _){
              if (autoPlayValue == null){
                return const SizedBox.shrink();
              }
              return TextButton(
                onPressed: (){
                  autoPlayValue
                      ? _stopAutoPlay()
                      : _autoplay2() //_startAutoPlay()
                      ;
                  // _toggleAutoPlay();
                },
                child: Text(
                autoPlayValue
                    ? 'AutoPlay Off'
                    : 'AutoPlay'
                ),
              );
            }
            ),
        ],
      ),
      body: flashcardSetProvider.flashcards.isEmpty
          ?
          Center(
            child: SelectableText('No FlashCards Available!!! \n${flashcardSetProvider.id}'),
          )
          :
      Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.height - 175 - kToolbarHeight,
            width: double.infinity,
            decoration: BoxDecoration(
              // color:  flashcardSetProvider.categoryId.color2,
              image: DecorationImage(
                image: NetworkImage(flashcardSetProvider.theme)
              )
            ),

            child: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.8,
              width: MediaQuery.sizeOf(context).width * 0.75,
              child: PageView.builder(
                controller: _controller,
                itemCount: flashcardSetProvider.flashcards.length,
                onPageChanged: (int page) {
                  flashcardIndex.value = page;
                  context.read<FlashcardProvider>().setFlashcardIndex(flashcardIndex.value);
                  print(context.read<FlashcardProvider>().isFlipped);
                },
                itemBuilder: (context, index) {
                  return _buildAnimatedSlide(
                    FlashcardSlide(
                      // key: _cardKeys[index],
                      flashcardId: index,
                      frontImg: flashcardSetProvider.flashcards[index].front.imageMain,
                      backImg: flashcardSetProvider.flashcards[index].back.imageMain,
                      isFlipped: context.read<FlashcardProvider>().isFlipped[index],
                      // flipFlashcard: (){},
                    ),
                    flashcardSetProvider.flashcards[index].transition,
                    // SlideAnimationType.values[index],
                  );
                },
              ),
            ),

          ),
          SizedBox(
            height: 150,
            width: double.infinity,
            child: Column(
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: (){
                        _previousPage();
                      },
                      style: IconButton.styleFrom(
                        shape: const CircleBorder(),
                        backgroundColor: Colors.black,
                        padding: EdgeInsets.zero,
                      ),
                      icon: const Icon(Icons.chevron_left, color: Colors.white,),
                    ),
                    ValueListenableBuilder(
                        valueListenable: flashcardIndex,
                        builder: (context, val, _) {
                          return DotsIndicator(
                            dotsCount: flashcardSetProvider.flashcards.length,
                            position: val,
                            decorator: DotsDecorator(
                              size: const Size.square(9.0),
                              activeColor: appColorBlack,
                              activeSize: const Size(18.0, 9.0),
                              activeShape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5.0)),
                            ),
                          );
                        }
                    ),
                    IconButton(
                      onPressed: (){
                        _nextPage();
                      },
                      icon: const Icon(Icons.chevron_right, color: Colors.white,),
                      style: IconButton.styleFrom(
                          shape: const CircleBorder(),
                          backgroundColor: Colors.black
                      ),
                    ),
                  ],
                ),
                Container(
                  height: 75,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: appColorwhite,
                    borderRadius: BorderRadius.circular(35),
                    boxShadow: const [
                      BoxShadow(color: shadowColor, blurRadius: 10, offset: Offset(0,4)),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: (){
                          final provider = context.read<FlashcardProvider>();
                          if (provider.flashcardIndex != null){
                            if (provider.isCurrentFlashcardFlipped != null){
                              Navigator.of(context).push(
                                  MaterialPageRoute(
                                      builder: (context) => FlashcardVideo(
                                        videoUrl: provider.isCurrentFlashcardFlipped!
                                            ?
                                        flashcardSetProvider.
                                        flashcards[provider.flashcardIndex!].
                                        back.videoURL
                                        :
                                        flashcardSetProvider.
                                        flashcards[provider.flashcardIndex!].
                                        front.videoURL,
                                      )
                                  )
                              );
                            }
                          }
                        },
                        child: const Column(
                          children: [
                            Icon(Icons.play_circle, color: shadowColor,),
                            Text('Video', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400,))
                          ],
                        )
                      ),
                      TextButton(
                        onPressed: ()async{
                          final fc = context.read<FlashcardProvider>();
                          if (fc.isCurrentFlashcardFlipped  != null && fc.isCurrentFlashcardFlipped!){
                            await _audioPlayer.setUrl(flashcardSetProvider.flashcards[flashcardIndex.value].back.audioURL).then((value) {
                              _audioPlayer.play();
                            });
                          } else{
                            await _audioPlayer.setUrl(flashcardSetProvider.flashcards[flashcardIndex.value].back.audioURL).then((value) {
                              _audioPlayer.play();
                            });
                          }
                        },
                        child: const Column(
                          children: [
                            Icon(Icons.audiotrack_outlined, color: shadowColor,),
                            Text('Audio', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400))
                          ],
                        )
                      ),
                      TextButton(
                        onPressed: (){},
                        child: const Column(
                          children: [
                            Icon(Icons.ac_unit, color: shadowColor,),
                            Text('3D Model', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400))
                          ],
                        )
                      ),
                      TextButton(
                        onPressed: (){
                          final provider = context.read<FlashcardProvider>();
                          if (provider.flashcardIndex != null){
                            if (provider.isCurrentFlashcardFlipped != null){
                              Navigator.of(context).push(
                                  MaterialPageRoute(
                                      builder: (context) => FlashcardImage(
                                        imageUrl: provider.isCurrentFlashcardFlipped!
                                            ?
                                        flashcardSetProvider.
                                        flashcards[provider.flashcardIndex!].
                                        back.imageURL
                                            :
                                        flashcardSetProvider.
                                        flashcards[provider.flashcardIndex!].
                                        front.imageURL,
                                      )
                                  )
                              );
                            }
                          }
                        },
                        child: const Column(
                          children: [
                            Icon(Icons.image, color: shadowColor,),
                            Text('Image', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400))
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedSlide(FlashcardSlide slide, SlideAnimationType animationType) {
    switch (animationType) {
      case SlideAnimationType.fade:
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            double value = 1.0;
            if (_controller.position.haveDimensions) {
              value = _controller.page! - flashcardIndex.value;
              value = (1 - (value.abs() * 0.3)).clamp(0.0, 1.0);
            }
            return Opacity(
              opacity: value,
              child: slide,
            );
          },
          child: slide,
        );
      case SlideAnimationType.scale:
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            double value = 1.0;
            if (_controller.position.haveDimensions) {
              value = _controller.page! - flashcardIndex.value;
              value = (1 - (value.abs() * 0.3)).clamp(0.0, 1.0);
            }
            return Transform.scale(
              scale: value,
              child: slide,
            );
          },
          child: slide,
        );
      case SlideAnimationType.rotate:
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            double value = 0.0;
            if (_controller.position.haveDimensions) {
              value = _controller.page! - flashcardIndex.value;
            }
            return Transform.rotate(
              angle: value * 3.14 / 2,
              child: slide,
            );
          },
          child: slide,
        );
      default:
        return slide;
    }
  }


}
