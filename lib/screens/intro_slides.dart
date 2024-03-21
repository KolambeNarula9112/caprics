import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/auth/login_screen.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/mediaPlayers/video_player_view.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:caprics/widgets/textWidgets/intro_welcome_text.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:chewie/chewie.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class IntroSlides extends StatefulWidget {
  const IntroSlides({super.key});

  @override
  State<IntroSlides> createState() => _IntroSlidesState();
}

class _IntroSlidesState extends State<IntroSlides> {
  late VideoPlayerController videoPlayerController;
  late ChewieController chewieController;
  bool videoDone = false;

  List introSlides = [
    ['assets/appIntroSlides/slide1.png', 'Free courses for you to find your way to learning.'],
    ['assets/appIntroSlides/slide2.png', 'Easy and fast learning at any time to help you improve various skills.'],
    ['assets/appIntroSlides/slide3.png', 'Study according to the study plan, make study more motivated.'],
  ];
  int currentIndex = 0;
  @override
  void initState() {
    super.initState();
    videoDone = false;
    videoPlayerController = VideoPlayerController.asset(
        'assets/intro_video.mp4'
    );
    chewieController = ChewieController(
        showControlsOnInitialize: false,
        showControls: false,
        autoPlay: true,
        autoInitialize: true,
        allowedScreenSleep: false,
        zoomAndPan: true,
        customControls: const CupertinoControls(
          backgroundColor: Colors.transparent,
          iconColor: Colors.white,
        ),
        videoPlayerController: videoPlayerController,
      aspectRatio: Constants.width/(Constants.height-38)
    );

    videoPlayerController.addListener(() {
      if(videoPlayerController.value.position == videoPlayerController.value.duration) {
        videoPlayerController.dispose();
        chewieController.dispose();
        videoDone = true;
        setState(() {});
        debugPrint('video ended');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      backgroundColor: Colors.white,
      body: !videoDone ?
      Chewie(
        controller: chewieController,
      ):
      SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 30,),
            GestureDetector(
              onTap: currentIndex != (introSlides.length -1)? () {
                nextScreenReplacement(context, const LoginScreen());
              }: null,
              child: Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Text(
                    currentIndex != (introSlides.length -1)? 'Skip': '',
                    style: setTextStyle(18, FontWeight.w400),
                  ),
                ),
              ),
            ),
            CarouselSlider.builder(
              itemCount: introSlides.length,
              itemBuilder: (context, index, currentIndex) {
                return Column(
                  // mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 35, right: 35, top: 20, bottom: 40),
                      child: Image.asset(introSlides[index][0], fit: BoxFit.fill,),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 90),
                      child: Text(
                          introSlides[index][1],
                          textAlign: TextAlign.center,
                          style: setTextStyle(18, FontWeight.w400),
                      ),
                    ),
                  ],
                );
              },
              options: CarouselOptions(
                viewportFraction: 1.0,
                aspectRatio: 0.75,
                // autoPlay: true,
                autoPlay: currentIndex !=2? true: false,
                reverse: false,
                enableInfiniteScroll: false,
                autoPlayInterval: const Duration(seconds: 3),
                autoPlayAnimationDuration: const Duration(milliseconds: 1000),
                onPageChanged: (index, reason) {
                  setState(() {
                    currentIndex = index;
                  });
                },
              ),
            ),
            DotsIndicator(
              decorator: DotsDecorator(
                  activeColor:const Color.fromRGBO(21, 22, 23, 1),
                  color: const Color.fromRGBO(227, 227, 227, 1),
                  size: const Size(12, 5),
                  activeSize: const Size(32,5),
                  activeShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4)
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                  ),
                  spacing: const EdgeInsets.symmetric(horizontal: 3)
              ),
              dotsCount: introSlides.length,
              position: currentIndex,
            ),
            const SizedBox(height: 50,),
            currentIndex==introSlides.length-1?
            yellowRoundedButton(goToLogin, 'Get Started',  buttonPadding: 90):
            Flexible(
              child: Column(
                children: [
                  const Expanded(child: SizedBox()),
                  introWelcomeText(context),
                  const SizedBox(height: 5,)
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  goToLogin() {
    nextScreenReplacement(context, const LoginScreen());
  }
}
