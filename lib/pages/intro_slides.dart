import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:caprics/widgets/text_widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class IntroSlides extends StatefulWidget {
  const IntroSlides({super.key});

  @override
  State<IntroSlides> createState() => _IntroSlidesState();
}

class _IntroSlidesState extends State<IntroSlides> {

  List introSlides = [
    ['assets/appIntroSlides/slide1.png', 'Free courses for you to find your way to learning.'],
    ['assets/appIntroSlides/slide2.png', 'Easy and fast learning at any time to help you improve various skills.'],
    ['assets/appIntroSlides/slide3.png', 'Study according to the study plan, make study more motivated.'],
  ];
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar,
      body: Column(
        children: [
          const SizedBox(height: 30,),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Text(
                'Skip',
                style: setTextStyle(18, FontWeight.w400),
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
              aspectRatio: 0.8,
              // autoPlay: true,
              autoPlay: currentIndex !=2? true: false,
              reverse: false,
              enableInfiniteScroll: false,
              autoPlayInterval: const Duration(seconds: 2),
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
                size: const Size(15, 7),
                activeSize: const Size(35,7),
                activeShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4)
                ),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                ),
                spacing: const EdgeInsets.all(5)),
            dotsCount: introSlides.length,
            position: currentIndex,
          ),
          const SizedBox(height: 80,),
          currentIndex==2?
          ElevatedButton(
            onPressed: () {

            },
            style: ElevatedButton.styleFrom(
                backgroundColor: appColorYellow,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50000))
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              child: Text(
                'Get Started',
                style: setTextStyle(20.0, FontWeight.w600),
              ),
            ),
          ):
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
    );
  }
}
