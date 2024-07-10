import 'dart:async';
import 'dart:ffi';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_carousel_slider/carousel_slider.dart' as fcs;

class SlideShowSample extends StatefulWidget {
  const SlideShowSample({Key? key}) : super(key: key);

  @override
  State<SlideShowSample> createState() => _SlideShowSampleState();
}

class _SlideShowSampleState extends State<SlideShowSample> {

  final List<Color> colors = [
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.indigo,
    Colors.purple,
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.indigo,
    Colors.purple,
  ];
  final List<String> letters = [
    "A",
    "B",
    "C",
    "D",
    "E",
    "F",
    "G",
    "H",
    "I",
    "J",
    "K",
    "L",
    "M",
    "N",
  ];

  bool _isPlaying = false;
  final GlobalKey<CarouselSliderState> _sliderKey = GlobalKey<CarouselSliderState>();

  final fcs.CarouselSliderController controller = fcs.CarouselSliderController();

  int currentPage = 0;

  final List<fcs.SlideTransform> transformations = [
    fcs.ZoomOutSlideTransform(),
    fcs.AccordionTransform(),
    fcs.BackgroundToForegroundTransform(),
    fcs.CubeTransform(),
    fcs.DepthTransform(),
    fcs.FlipHorizontalTransform(),
    fcs.FlipVerticalTransform(),
    fcs.ForegroundToBackgroundTransform(),
    fcs.ParallaxTransform(),
    fcs.TabletTransform(),
    fcs.StackTransform(),
    fcs.RotateUpTransform(),
    fcs.RotateDownTransform(),
    fcs.DefaultTransform(),
  ];

  Timer? _timer;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Slide Show Sample"),
        actions: [
          IconButton(
              onPressed: (){

              },
              icon: const Icon(Icons.play_circle))
        ],
      ),
      body: ListView(
        children: <Widget>[
          Container(
            height: 500,
            child: fcs.CarouselSlider.builder(
                key: _sliderKey,
                unlimitedMode: true,
                controller: controller,
                onSlideChanged: (n){
                  print('currentpage: $currentPage n: $n');
                    setState(() {
                      currentPage = n % letters.length;
                    });
                },
                slideBuilder: (index) {
                  return Container(
                    alignment: Alignment.center,
                    color: colors[index],
                    child: Text(
                      letters[index],
                      style: TextStyle(fontSize: 200, color: Colors.white),
                    ),
                  );
                },
                slideTransform: transformations[currentPage],
                slideIndicator: fcs.CircularSlideIndicator(
                  padding: EdgeInsets.only(bottom: 32),
                ),
                itemCount: colors.length),
          ),
          Row(
            children: [
              IconButton(
                onPressed: (){
                  controller.previousPage(Duration(milliseconds: 500));
                },
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.blue
                  ),
                icon: const Icon(Icons.chevron_left)
              ),
              IconButton(
                onPressed: (){
                  controller.nextPage(Duration(milliseconds: 500));
                },
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.blue
                  ),
                icon: const Icon(Icons.chevron_right)
              ),

            ],
          ),
        ],
      ),
    );
  }
}
