import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class EbookPageSlider extends StatefulWidget {
  const EbookPageSlider({super.key});

  @override
  State<EbookPageSlider> createState() => _EbookPageSliderState();
}

class _EbookPageSliderState extends State<EbookPageSlider> {

  List continueReading = [
    {
      'tittle': "Lorem ipsum dolor sit vitae justo in nec egestas et justo.Lorem ipsum dolor sit vitae justo in nec egestas et justo.Lorem ipsum dolor sit vitae justo in nec egestas et justo. Cras rutrum ut kjkum ut",
    },
    {
      'tittle': "Lorem ipsum dolor sit vitae justo in nec egestas et justo. Cras rutrum ut kjkum ut......",
    },
    {
      'tittle': "Lorem ipsum dolor sit vitae justo in nec egestas et justo. Cras rutrum ut kjkum ut......",
    },
  ];

  ScrollController scrollController = ScrollController();
  List<ScrollController> scrollControllers = [];
  bool isVerticalScrolling = false,isScrolling = false;
  int currentIndex = 0, selectedIndex = 0;
  double _sliderValue = 0.0;


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, '',
          back: true,
          search: true,
          searchFunction: searchFunctions,
          textStyle: true,
          textStyleFunction: textStyleFunction,
          more: true,
          moreFunction: moreFunction,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              //crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                    alignment: Alignment.center,
                    child: Text('Lorem ipsum dolor sit amet',style: setTextStyle(18, FontWeight.w400),)
                ),
                vGap(10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  color: Colors.grey.withOpacity(.30),
                  child: CarouselSlider.builder(
                      itemCount: continueReading.length,
                      itemBuilder: (context, index, ind) {
                        final detailItem = continueReading[index];
                        return Padding(
                          padding: const EdgeInsets.only(left: 0,right: 0,top: 10,bottom: 10),
                          child: Container(
                            width: MediaQuery.of(context).size.width*.90,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(2),
                              border: Border.all(color: appColorYellow),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(.30),
                                  spreadRadius: 5,
                                  blurRadius: 7,
                                  offset: const Offset(0, 0),
                                ),
                              ],
                            ),
                            child: SingleChildScrollView(
                              controller: scrollController..addListener(() {
                                // debugPrint('in vertical');
                                isVerticalScrolling = true;
                              }),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal:12),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: Image.asset('assets/sideBarIcons/bookmark.png', height: 20,)),
                                    vGap(10),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                                      child: Text(
                                        detailItem['tittle'],
                                        style: setTextStyle(12, FontWeight.w400,),
                                      ),
                                    ),

                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      options: CarouselOptions(
                          initialPage: selectedIndex,
                          height: /*animationsHeight == 0 ? height * 0.78 : */height * 0.72,
                          viewportFraction: 1.0,
                          enableInfiniteScroll: false,
                          onPageChanged: (index , reason) {
                            isVerticalScrolling = false;
                            currentIndex = index;
                          },
                          onScrolled: (value) {
                            isScrolling = true;
                            if(value != null) {
                              if((value % 1) == 0) {
                                isScrolling = false;
                                // debugPrint('value!@# $value $currentIndex');
                                if(!isVerticalScrolling) {

                                }
                              }
                            }
                          }
                      )
                  ),
                ),
                vGap(20),

                // Container(
                //   decoration: BoxDecoration(
                //     color: appColorYellow.withOpacity(.30)
                //   ),
                //   child: Row(
                //     children: [
                //       Column(
                //         children: [
                //           Row(
                //             children: [
                //               Text('Chapter 1',style: setTextStyle(14, FontWeight.w600),),
                //             ],
                //           ),
                //           Text('Introduction',style: setTextStyle(14, FontWeight.w600),),
                //         ],
                //       )
                //     ],
                //   ),
                // )
              ],
            ),
          ),
        ),
      ),

        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Padding(
            padding: const EdgeInsets.only(top:50),
            child:  Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                  color: appColorYellow.withOpacity(.25),
                  height: 80,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text('Chapter 1',style: setTextStyle(14, FontWeight.w600),),
                              hGap(8),
                              Container(
                                height: 12,
                                width: 12,
                                decoration: BoxDecoration(
                                    color: appColorBlack,
                                    shape: BoxShape.circle
                                ),
                                padding: const EdgeInsets.all(0),
                                child: const Align(alignment:Alignment.center,child: Icon(Icons.keyboard_arrow_down,color: Colors.white,size: 10,))
                              ),
                            ],
                          ),
                          Text('Introduction',style: setTextStyle(12, FontWeight.w500,appColorGrey),),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Text('25 of 29',style: setTextStyle(14, FontWeight.w600),),
                              hGap(8),
                              Container(
                                  height: 12,
                                  width: 12,
                                  decoration: BoxDecoration(
                                      color: appColorBlack,
                                      shape: BoxShape.circle
                                  ),
                                  padding: const EdgeInsets.all(0),
                                  child: const Align(alignment:Alignment.center,child: Icon(Icons.keyboard_arrow_down,color: Colors.white,size: 10,))
                              ),
                            ],
                          ),
                          vGap(5),
                          Slider(
                            activeColor: appColorYellow,
                            value: _sliderValue,
                            min: 0.0,
                            max: 100.0,
                            onChanged: (value) {
                              setState(() {
                                _sliderValue = value;
                              });
                            },
                          ),
                          //Text('Introduction',style: setTextStyle(12, FontWeight.w500,appColorGrey),),
                        ],
                      ),
                    ],
                      ),
                ),
                Positioned(
                  top: -20,
                  width: 50,
                  height: 50,
                  child: Container(
                      decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle
                      ),
                      padding: const EdgeInsets.all(4),
                      child: Container(
                          decoration: BoxDecoration(
                              color: appColorYellow,
                              shape: BoxShape.circle
                          ),
                          padding: const EdgeInsets.all(4),
                          child: Icon(Icons.play_arrow,color: Colors.white,)
                      ),
                  ),
                ),
              ],
            ),
        )

    );
  }
  moreFunction(){

  }
  searchFunctions(){

  }
  textStyleFunction(){

  }
}
