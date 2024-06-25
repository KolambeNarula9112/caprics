import 'dart:ffi' as ffi;

import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/stateManagementProviders/media/flashcard_provider.dart';
import 'package:caprics/models/flashcard_models.dart';
import '../../widgets/app_bar_widgets.dart';
import 'dart:math' as math;

import '../../widgets/text_style_widgets.dart';

class FlashcardSetContentScreen extends StatefulWidget {
  const FlashcardSetContentScreen({Key? key, required this.flashcardSetId}) : super(key: key);
  final String flashcardSetId;

  @override
  State<FlashcardSetContentScreen> createState() => _FlashcardSetContentScreenState();
}

class _FlashcardSetContentScreenState extends State<FlashcardSetContentScreen> with SingleTickerProviderStateMixin{

  // 6673ca5c2d19db13ad29c5bd;
  final PageController _controller = PageController();
  CarouselController carouselController = CarouselController();

  ValueNotifier<int> flashcardIndex = ValueNotifier<int>(0);

  final AudioPlayer _audioPlayer = AudioPlayer();

  late AnimationController _animationController;
  late Animation<double> _animation;

  // List<bool> isFrontSide = <bool>[];
  String isFrontSide = '';

  // void _animateSlider() {
  //   Future.delayed(Duration(seconds: 2)).then((_) {
  //     int nextPage = _controller.page.round() + 1;
  //
  //     if (nextPage == _list.length) {
  //       nextPage = 0;
  //     }
  //
  //     _controller
  //         .animateToPage(nextPage, duration: Duration(seconds: 1), curve: Curves.linear)
  //         .then((_) => _animateSlider());
  //   });
  // }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final flashcardProvider = context.read<FlashcardProvider>();
      if (flashcardProvider.flashcardSets == null || flashcardProvider.flashcardSets!.isEmpty){
        flashcardProvider.fetchFlashcardSets();
      }
      _animation.addListener(() {
        // flashcardProvider.nl();
        setState((){});
      });
    });
    _animationController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 500)
    );
    _animation = Tween<double>(
        begin: 0, end: 1
    ).animate(_animationController);
    super.initState();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _controller.dispose();
    super.dispose();
  }

  _flip(){

    // if(isFrontSide.value[flashcardIndex.value] == '1'){
    //   _animationController.reverse();
    // } else{
    //   _animationController.forward();
    // }



    if (_animationController.status != AnimationStatus.forward) {
      if (isFrontSide[flashcardIndex.value] == '1') {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
      String s = '';
      for( int i = 0; i < isFrontSide.length ; i++){
        if (i == flashcardIndex.value){
          if(isFrontSide[i] == '1'){
            s += '0';
          } else {
            s += '1';
          }
        }else{
          s += isFrontSide[i];
        }
      }
      isFrontSide = s;
    }
  }

  @override
  Widget build(BuildContext context) {
    final flashcardSetProvider = context.select<FlashcardProvider, FlashcardSetModel?>((provider) {
      if (provider.flashcardCategories == null || provider.flashcardCategories!.isEmpty){
        return null;
      }
      if (provider.flashcardSets!.any((flashcardSet) => flashcardSet.id == widget.flashcardSetId)){
        return provider.flashcardSets!.firstWhere((flashcardSet) {
          if (flashcardSet.id == widget.flashcardSetId){
            if (isFrontSide.isEmpty){
              for (FlashcardModel _ in flashcardSet.flashcards){
                isFrontSide += '1';
              }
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
              _flip();
            },
            icon: const Icon(Icons.flip)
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
            color: appColorBabyPinkDark,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: (){
                    carouselController.previousPage();
                  },
                  style: IconButton.styleFrom(
                    shape: const CircleBorder(),
                    backgroundColor: Colors.black
                  ),
                  icon: const Icon(Icons.chevron_left, color: Colors.white,),
                ),
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.8,
                  width: MediaQuery.sizeOf(context).width * 0.75,
                  child: CarouselSlider(
                    options: CarouselOptions(
                      height: MediaQuery.sizeOf(context).height * 0.65,
                      enlargeCenterPage: true,
                      viewportFraction: 1,
                      onPageChanged: (i, reason){
                        flashcardIndex.value = i;
                      }
                    ),
                    carouselController: carouselController,
                    items: flashcardSetProvider.flashcards.map((flashcard) {
                      bool flipped = isFrontSide[flashcardIndex.value] == '0';
                      Container card = Container(
                        width: MediaQuery.of(context).size.width,
                        margin: const EdgeInsets.symmetric(horizontal: 5.0),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          border: Border.all(color: Colors.brown, width: 10),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text( flipped ? 'BACK' : 'FRONT', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20),),
                            Image.network(
                                flipped
                                    ? flashcard.back.imageURL
                                    : flashcard.front.imageURL
                            ),
                          ],
                        ),
                      );
                      return Transform(
                          transform: Matrix4.rotationY(_animation.value * math.pi),
                          alignment: Alignment.center,
                          child: flipped
                              ?
                          Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.rotationY(math.pi),
                              child: card,
                          )
                              :
                          card
                      );
                    }).toList(),
                  ),
                ),

                IconButton(
                  onPressed: (){
                    carouselController.nextPage();
                  },
                  icon: const Icon(Icons.chevron_right, color: Colors.white,),
                  style: IconButton.styleFrom(
                      shape: const CircleBorder(),
                      backgroundColor: Colors.black
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            height: 150,
            width: double.infinity,
            child: Column(
              children: [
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

                Container(
                  height: 75,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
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
                        onPressed: (){},
                        child: const Column(
                          children: [
                            Icon(Icons.play_circle, color: shadowColor,),
                            Text('Video', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400,))
                          ],
                        )
                      ),
                      TextButton(
                        onPressed: ()async{
                          if (isFrontSide[flashcardIndex.value] == '1'){
                            await _audioPlayer.setUrl(flashcardSetProvider.flashcards[flashcardIndex.value].front.audioURL).then((value) {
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
                        onPressed: (){},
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
}