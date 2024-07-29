import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../stateManagementProviders/media/monitor_progress_provider.dart';
import 'common_widgets.dart';

class ChapterProgress extends StatefulWidget {
  const ChapterProgress({Key? key}) : super(key: key);

  @override
  State<ChapterProgress> createState() => _ChapterProgressState();
}

class _ChapterProgressState extends State<ChapterProgress> {

  final CarouselController _carouselController = CarouselController();
  ValueNotifier<int> _carouselPage = ValueNotifier<int>(0);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MonitorProgressProvider>();
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          commonAppBar(provider.isPrimary ? 'Primary Progress' :'Pre - Primary Progress'),
          //carousel
          CarouselSlider(
            carouselController: _carouselController,
            items: List.generate(5, (int i){
              return Container(
                height: 130,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.green[200*i + 100]
                ),
                child: const FlutterLogo(),
              );
            }),
            options: CarouselOptions(
                height: 200,
                viewportFraction: 1,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 1),
                onPageChanged: (i, _){
                  _carouselPage.value = i;
                }
            ),
          ),
          ValueListenableBuilder<int>(
              valueListenable: _carouselPage,
              builder: (context, val, _){
                return DotsIndicator(
                  dotsCount: 5,
                  position: val,
                  decorator: const DotsDecorator(
                    color: Color(0x40000000),
                    activeColor: Color(0xFF000000),
                    size: Size(5,5),
                    activeSize: Size(7,7),
                  ),
                  onTap: (i){
                    _carouselController.jumpToPage(i);
                  },
                );
              }
          ),
          Expanded(
            child: ListView.separated(
              itemCount: 10,
              shrinkWrap: true,
              padding: const EdgeInsets.all(20),
              separatorBuilder: (context, index) => vGap(20),
              itemBuilder: (context, index){
                return Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: const [
                      BoxShadow(
                        offset: Offset(0,3),
                        blurRadius: 6,
                        color: Color(0x40000029),
                      ),
                    ],
                  ),
                  child: ExpandablePanel(
                    header: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 50,
                          width: 60,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const FlutterLogo(size: 20),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Chapter Name', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                              vGap(10),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: LinearProgressIndicator(
                                      value: 0.8,
                                      color: Colors.orange,
                                      minHeight: 10,
                                      backgroundColor: Colors.grey[300],
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                  ),
                                  hGap(10),
                                  const Text('80.0%', style: TextStyle(fontSize: 12)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    /*ListTile(
                      leading: Container(
                        height: 50,
                        width: 60,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: FlutterLogo(size: 20),
                      ),
                      title: Text('Chapter Name', style: TextStyle(fontSize: 16,)),
                      subtitle: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child:
                            LinearProgressIndicator(
                              value: 0.8,
                              color: Colors.orange,
                              minHeight: 10,
                              backgroundColor: Colors.grey[300],
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                          hGap(10),
                          const Text('80.0%', style: TextStyle(fontSize: 12)),
                       ],
                     ),
                    ),*/

                    collapsed: const SizedBox.shrink(),
                    expanded: ListView.builder(
                        itemCount: 5,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index){
                          return Container(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              border: Border.symmetric(horizontal: BorderSide(width: 0.2))
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Identification of upper case', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),),
                                    Icon(Icons.check_circle, color: Colors.green,)
                                  ],
                                ),
                                vGap(10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('By: BalaKumari', style: TextStyle(fontSize: 12),),
                                    Text('On: 12-Feb-2024', style: TextStyle(fontSize: 12),),
                                  ],
                                ),
                              ],
                            ),
                          );
                        }
                    ),
                  )
                );
              }
            ),
          ),
        ],
      ),
    );
  }
}