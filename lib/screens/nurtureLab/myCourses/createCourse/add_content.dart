import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/search_content.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AddContent extends StatefulWidget {
  final String tabName;
  const AddContent({
    super.key,
    required this.tabName
  });

  @override
  State<AddContent> createState() => _AddContentState();
}

class _AddContentState extends State<AddContent> {
  final String dummyText = 'Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehi donec vehicula placerat tortor. Eu fames adipiscing praesent at. Nullam malesuada pellentesque enim malesuada scelerisque diam aliquam. Elementum id elementum odio venenatis sed amet.Lorem ipsum dolor sit amet consectetur lam malesuada pellentesque enim.';
  List<Widget> myWidgetItems = [];
  List<String> tabTitles = ['Tab 1'];

  @override
  void initState() {
    super.initState();
    myWidgetItems = [
      Column(
        mainAxisSize: MainAxisSize.min,
        key: const ValueKey(1),
        children: [
          IntrinsicHeight(
            child: Row(
              children: [
                Container(
                  decoration:
                  BoxDecoration(shape: BoxShape.circle, color: appColorYellow),
                  padding: const EdgeInsets.all(5),
                  child: const ImageIcon(
                    AssetImage('assets/icons/web.png'),
                    color: Colors.white,
                  ),
                ),
                const VerticalDivider(),
                Text(
                  'Domain Name',
                  style: setTextStyle(15, FontWeight.w400,
                      Colors.black.withOpacity(0.38)),
                )
              ],
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
      Column(
        mainAxisSize: MainAxisSize.min,
        key: const ValueKey(2),
        children: [
          Flexible(
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        offset: const Offset(1.0, 0),
                        blurRadius: 1,
                        spreadRadius: 2)
                  ]),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  IntrinsicHeight(
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(100),
                                bottomLeft: Radius.circular(100),
                              ),
                              border: Border.all(color: appColorYellow, width: 2)),
                        ),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                            child: Text(
                              dummyText,
                              style: setTextStyle(12, FontWeight.w400),
                              softWrap: true,
                              textAlign: TextAlign.justify,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: -15,
                    right: 0,
                    child: Stack(
                      alignment: Alignment.centerRight,
                      clipBehavior: Clip.none,
                      children: [
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: appColorYellow,
                                  shape: BoxShape.circle),
                              padding: const EdgeInsets.all(6),
                              child: Image.asset(
                                'assets/icons/flashbulbOn.png',
                                height: 22,
                                width: 22,
                                // color: Colors.white,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  color: appColorYellow,
                                  borderRadius: const BorderRadius.only(
                                      topRight: Radius.circular(6))),
                              alignment: AlignmentDirectional.centerEnd,
                              padding: const EdgeInsets.all(4),
                              child: Text(
                                'Knowledge',
                                style: setTextStyle(
                                    11.5, FontWeight.w400, Colors.white),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          decoration: BoxDecoration(
                              color: appColorYellow,
                              borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(6))),
                          alignment: AlignmentDirectional.centerEnd,
                          padding: const EdgeInsets.only(
                              top: 4, bottom: 4, right: 4, left: 9),
                          child: Text(
                            'Knowledge',
                            style:
                            setTextStyle(11.5, FontWeight.w400, Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
        ],
      )
    ];
  }

  updateMyList(oldIndex, newIndex) {
    setState(() {
      if(oldIndex < newIndex) {
        newIndex--;
      }
      final item = myWidgetItems.removeAt(oldIndex);
      myWidgetItems.insert(newIndex, item);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            floating: true,
            scrolledUnderElevation: 0,
            backgroundColor: Colors.white,
            systemOverlayStyle: const SystemUiOverlayStyle(
                statusBarColor: Colors.white, statusBarIconBrightness: Brightness.dark),
            leading: Padding(
              padding: const EdgeInsets.all(0),
              child: IconButton(
                onPressed: () {
                  if (Navigator.of(context).canPop()) {
                    Navigator.pop(context);
                  } else {
                    nextScreenReplacement(
                        context,
                        const LandingScreen(
                          landingIndex: 0,
                        ));
                  }
                },
                icon: SvgPicture.asset(
                  'assets/icons/backArrow.svg',
                  height: 18,
                ),
              ),
            ),
            titleSpacing: 0,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Text(
                          'Subtopic Name > ${widget.tabName}',
                          style: setTextStyle(19.0, FontWeight.w600),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 20,
                    ),
                  ],
                ),
                Text('Add Content', style: setTextStyle(12, FontWeight.w400),)
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(right: 20, top: 20, left: 20),
              child: ReorderableListView(
                shrinkWrap: true,
                onReorder: (int oldIndex, int newIndex) => updateMyList(oldIndex, newIndex),
                children: myWidgetItems.map((e) => e).toList(),
              )
            ),
          )
        ],
      ),
      floatingActionButton: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(0),
            shape: const CircleBorder(),
          ),
          onPressed: (){
            nextScreen(context, const SearchContent());
          },
          child: Container(
              decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomRight,
                      colors: [
                        Color.fromRGBO(251, 227, 165, 1),
                        Color.fromRGBO(255, 195, 39, 1)
                      ]
                  )
              ),
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.add, size: 40,color: Colors.white,),
              )
          )
      ),
    );
  }
}
