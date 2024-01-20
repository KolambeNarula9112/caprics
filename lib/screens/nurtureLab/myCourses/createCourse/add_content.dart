import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/nurtureLab/myCourses/createCourse/search_content.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class AddContent extends StatefulWidget {
  const AddContent({super.key});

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
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: GestureDetector(
                    onTap: (){
                      nextScreen(context, const SearchContent());
                    },
                    child: const Icon(Icons.add, size: 15,)
                ),
              ),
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
            ],
          ),
          const SizedBox(height: 15),
        ],
      ),
      Column(
        mainAxisSize: MainAxisSize.min,
        key: const ValueKey(2),
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: GestureDetector(
                    onTap: (){
                      nextScreen(context, const SearchContent());
                    },
                    child: const Icon(Icons.add, size: 15,)
                ),
              ),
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
            ],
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
          getBackButtonSliverAppBar(context, 'Add Content'),
          SliverToBoxAdapter(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: GestureDetector(
                          onTap: (){
                            tabTitles.add('Tab ${tabTitles.length+1}');
                            setState(() {});
                          },
                          child: const Icon(Icons.add, size: 15,)
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Column(
                          children: [
                            const SizedBox(height: 12),
                            Wrap(
                              children: tabTitles.map((e) => Row(
                                children: [
                                  Stack(
                                    alignment: Alignment.topCenter,
                                    clipBehavior: Clip.none,
                                    children: [
                                      Positioned(
                                        right: -12,
                                        top: -15,
                                        child: IconButton(
                                          visualDensity: VisualDensity(horizontal: -4, vertical: -4),
                                          padding: EdgeInsets.all(0),
                                          alignment: AlignmentDirectional.centerEnd,
                                          onPressed: () {
                                            tabTitles.removeAt(tabTitles.indexOf(e));
                                            setState(() {});
                                          },
                                          icon: Container(
                                              clipBehavior: Clip.antiAlias,
                                              decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.cyanAccent
                                              ),
                                              child: const Icon(Icons.close, color: Colors.red, size: 18,)),
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          showDialog(
                                              context: context,
                                              builder: (context) {
                                                return AlertDialog(
                                                  title: Text('Tab Name', style: setTextStyle(16, FontWeight.w600),),
                                                  content: Column(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      TextFormField(
                                                        decoration: textInputDecoration.copyWith(
                                                          contentPadding: const EdgeInsets.symmetric(horizontal: 15)
                                                        ),
                                                        cursorColor: Colors.black,
                                                      )
                                                    ],
                                                  ),
                                                );
                                              }
                                          );
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(5),
                                              border: Border.all(color: Colors.grey)
                                          ),
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          child: Text(e, style: setTextStyle(15, FontWeight.w500),),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(width: 10)
                                ],
                              )).toList()
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(right: 20, top: 20),
              child: ReorderableListView(
                shrinkWrap: true,
                onReorder: (int oldIndex, int newIndex) => updateMyList(oldIndex, newIndex),
                children: myWidgetItems.map((e) => e).toList(),
              )
            ),
          )
        ],
      ),
    );
  }
}
