import 'dart:async';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/stateManagementProviders/media/flashcard_provider.dart';
import 'package:caprics/models/flashcard_models.dart';
import 'flashcard_image.dart';
import 'flashcard_slide.dart';
import 'flashcard_video.dart';
import 'slideshow_sample.dart';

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

  bool? isPortraitMode;

  FlashcardSetModel? flashcardSet;
  String? error;

  final ValueNotifier<bool?> _autoPlaying = ValueNotifier<bool?>(null);

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      try{
        flashcardSet = context.read<FlashcardProvider>().getSet(widget.flashcardSetId);
      } catch(e){
        error = e.toString();
      } finally{
        if (flashcardSet != null){
          isPortraitMode = flashcardSet!.isPortrait;
          if (isPortraitMode!){
            setOrientation();
          }
          if (flashcardSet!.flashcards.isNotEmpty){
            _autoPlaying.value ??= false;
          }
          setState(() {});
        }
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
    super.dispose();
  }

  void _nextPage() {
    if (flashcardIndex.value < flashcardSet!.flashcards.length - 1) {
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
        flashcardIndex.value = flashcardSet!.flashcards.length - 1;
    }
    context.read<FlashcardProvider>().setFlashcardIndex(flashcardIndex.value);
    _controller.animateToPage(
      flashcardIndex.value,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  //recursive
  _startAutoplay({bool autoplaystart = true})async{
    if (autoplaystart){
      _autoPlaying.value = true;
    }
    final provider = context.read<FlashcardProvider>();
    // print('Index: ${provider.flashcardIndex!} _autoplay2($autoplaystart) _autoPlaying.value ${_autoPlaying.value} isFlipped: ${provider.isCurrentFlashcardFlipped!}');
    int duration = !provider.isCurrentFlashcardFlipped! ? (flashcardSet!.flashcards[provider.flashcardIndex!].front.duration) : (flashcardSet!.flashcards[provider.flashcardIndex!].back?.duration ?? 1);
    debugPrint('autoplay duration @@@ : $duration');
    try{
      if(_autoPlaying.value!){
        Future.delayed(
            Duration(seconds: duration <= 2? duration: 2),
                (){
              if(!provider.isCurrentFlashcardFlipped!){
                context.read<FlashcardProvider>().toggleFlip();
                setState((){});
                _startAutoplay(autoplaystart: false);
              } else {
                if(provider.flashcardIndex! == flashcardSet!.flashcards.length - 1){
                  // print('turning autoplay off, ${provider.flashcardIndex!} ${length}');
                  _autoPlaying.value = false;
                } else {
                  _nextPage();
                  _startAutoplay(autoplaystart: false);
                }
              }
            }
        );
      }
    } catch(e){
      debugPrint('Exception in Recursive AutoPlay: $e');
    }
  }

  _stopAutoPlay(){
    _autoPlaying.value = false;
    // if(timer!.isActive){
    //   timer!.cancel();
    // }
  }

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

  @override
  Widget build(BuildContext context) {
    // final flashcardSetProvider = context.select<FlashcardProvider, FlashcardSetModel?>((provider) {
    //   if (provider.flashcardCategories == null || provider.flashcardCategories!.isEmpty){
    //     return null;
    //   }
    //   if (provider.flashcardSets!.any((flashcardSet) => flashcardSet.id == widget.flashcardSetId)){
    //     return provider.flashcardSets!.firstWhere((flashcardSet) {
    //       if (flashcardSet.id == widget.flashcardSetId){
    //
    //         length = flashcardSet.flashcards.length;
    //
    //         if (isPortraitMode == null){
    //           isPortraitMode = flashcardSet.isPortrait;
    //           if (isPortraitMode!){
    //             setOrientation();
    //           }
    //         }
    //
    //         if (flashcardSet.flashcards.isNotEmpty){
    //           flashcards = flashcardSet.flashcards;
    //           _autoPlaying.value ??= false;
    //         }
    //
    //         return true;
    //       }
    //       return false;
    //     });
    //   }
    //   return null;
    // });

    if(error != null){
      return Scaffold(
        body: Center(
          child: Text(error!),
        ),
      );
    }
    if(flashcardSet == null){
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
    if (error == null && flashcardSet != null){
      return Scaffold(
        appBar: AppBar(
          title: Text(flashcardSet!.title),
          titleTextStyle : setTextStyle(19, FontWeight.w700),
          actions: [
            IconButton(
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) =>  const SlideShowSample()));
                  // context.read<FlashcardProvider>().toggleFlip();
                  // setState((){});
                },
                icon: const Icon(Icons.flip)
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
                          : _startAutoplay() //_startAutoPlay()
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
        body: flashcardSet!.flashcards.isEmpty
            ?
        Center(
          child: SelectableText('No FlashCards Available!!! \n${flashcardSet!.id}'),
        )
            :
        Column(
          children: [
            Container(
              height: MediaQuery.of(context).size.height - 192 - kToolbarHeight,
              width: double.infinity,
              decoration: BoxDecoration(
                // color:  flashcardSetProvider.categoryId.color2,
                  image: DecorationImage(
                      image: NetworkImage(flashcardSet!.theme)
                  )
              ),

              child: SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.8,
                width: MediaQuery.sizeOf(context).width * 0.75,
                child: PageView.builder(
                  controller: _controller,
                  itemCount: flashcardSet!.flashcards.length,
                  onPageChanged: (int page) {
                    flashcardIndex.value = page;
                    context.read<FlashcardProvider>().setFlashcardIndex(flashcardIndex.value);
                    debugPrint(context.read<FlashcardProvider>().isFlipped.toString());
                  },
                  itemBuilder: (context, index) {
                    return _buildAnimatedSlide(
                      FlashcardSlide(
                        frontImg: flashcardSet!.flashcards[index].front.contentId == 'NA'? flashcardSet!.flashcards[index].front.imageMain: context.read<FlashcardProvider>().libraryContent[flashcardSet!.flashcards[index].front.contentId]?.document?.fileName ?? '',
                        backImg: flashcardSet!.flashcards[index].back?.contentId == 'NA'? flashcardSet!.flashcards[index].back?.imageMain: context.read<FlashcardProvider>().libraryContent[flashcardSet!.flashcards[index].back?.contentId]?.document?.fileName ?? '',

                        // frontImg: flashcardSet!.flashcards[index].front.imageMain,
                        // backImg: flashcardSet!.flashcards[index].back?.imageMain,
                        isFlipped: context.read<FlashcardProvider>().isFlipped[index],
                      ),
                      flashcardSet!.flashcards[index].transition,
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
                              dotsCount: flashcardSet!.flashcards.length,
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
                                            flashcardSet!.
                                            flashcards[provider.flashcardIndex!].
                                            back?.videoURL??flashcardSet!.flashcards[provider.flashcardIndex!].front.videoURL
                                                :
                                            flashcardSet!.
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
                                await _audioPlayer.setUrl(
                                    flashcardSet!.flashcards[flashcardIndex.value].back?.audioURL??
                                        flashcardSet!.flashcards[flashcardIndex.value].front.audioURL
                                ).then((value) {
                                  _audioPlayer.play();
                                });
                              } else{
                                await _audioPlayer.setUrl(flashcardSet!.flashcards[flashcardIndex.value].front.audioURL).then((value) {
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
                                          flashcardSet!.
                                          flashcards[provider.flashcardIndex!].
                                          back?.imageURL??flashcardSet!.
                                          flashcards[provider.flashcardIndex!].
                                          front.imageURL
                                              :
                                          flashcardSet!.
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
    return const Scaffold(
      body: Center(
        child: Text('Something Went Wrong!!!'),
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
              value = (1 - (value.abs() )).clamp(0.0, 1.0);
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
              value = (1 - (value.abs())).clamp(0.0, 1.0);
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
