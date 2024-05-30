import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/screens/nurtureLab/nurture_lab_search_delegate.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:marquee/marquee.dart';
import 'bottomSheets/home/digital_library_bottom_sheet.dart';

AppBar appBar = AppBar(
  automaticallyImplyLeading: false,
  systemOverlayStyle: const SystemUiOverlayStyle(
      statusBarColor: Colors.white, statusBarIconBrightness: Brightness.dark),
  toolbarHeight: 0,
  scrolledUnderElevation: 0,
);

getBackButtonAppBar(
  context,
  title, {
  back = true,
  edit = false,
  editFunction = func,
  search = false,
  searchFunction = func,
  filter = false,
  filterFunction = func,
  cast = false,
  castFunction = func,
  more = false,
  moreFunction = func,
  addButton = false,
  addButtonFunction = func,
  addHint = false,
  addHintFunction = func,
  bookMark = false,
  bookMarkFunction = func,
  highlights = false,
  highlightsFunction = func,
  textStyle = false,
  textStyleFunction = func,
}) {
  return AppBar(
    backgroundColor: Colors.white,
    automaticallyImplyLeading: false,
    systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.white, statusBarIconBrightness: Brightness.dark),
    scrolledUnderElevation: 0,
    leading: back == false
        ? Builder(builder: (context) {
            return Padding(
              padding: const EdgeInsets.all(5.0),
              child: IconButton(
                // onPressed: () => Scaffold.of(context).openDrawer(),
                onPressed: () => digitalLibraryBottomSheet(context),
                icon: const ImageIcon(
                  AssetImage('assets/icons/menu.png'),
                  size: 21,
                ),
              ),
            );
          })
        : Padding(
            padding: const EdgeInsets.all(10.0),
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
              // onPressed: (){Navigator.pop(context);},
              icon: SvgPicture.asset(
                'assets/icons/backArrow.svg',
                height: 22,
              ),
            ),
          ),
    titleSpacing: 0,
    title: Text(
      title,
      style: setTextStyle(19, FontWeight.w700),
    ),
    actions: [
      Visibility(
        visible: edit,
        child: Row(
          children: [
            InkWell(
                onTap: editFunction,
                child: Text(
                  'Edit',
                  style: setTextStyle(12, FontWeight.w400),
                )),
            const SizedBox(
              width: 15,
            )
          ],
        ),
      ),
      Visibility(
        visible: cast,
        child: Row(
          children: [
            IconButton(
              visualDensity: const VisualDensity(
                horizontal: -4.0,
              ),
              onPressed: castFunction,
              icon: const ImageIcon(
                AssetImage('assets/icons/cast.png'),
                size: 21,
              ),
            ),
          ],
        ),
      ),
      Visibility(
        visible: filter,
        child: Row(
          children: [
            IconButton(
              visualDensity: const VisualDensity(
                horizontal: -4.0,
              ),
              onPressed: filterFunction,
              icon: const ImageIcon(
                AssetImage('assets/icons/filter_border.png'),
                size: 21,
              ),
            ),
            if (edit == false && search == false)
              const SizedBox(
                width: 10,
              )
          ],
        ),
      ),
      Visibility(
        visible: search,
        child: Row(
          children: [
            IconButton(
              visualDensity: const VisualDensity(
                horizontal: -4.0,
              ),
              onPressed: searchFunction,
              icon: const ImageIcon(
                AssetImage('assets/icons/search.png'),
                size: 20,
              ),
            ),
            // if (edit == false)
            //   const SizedBox(
            //     width: 10,
            //   )
          ],
        ),
      ),
      Visibility(
        visible: textStyle,
        child: Row(
          children: [
            IconButton(
              visualDensity: const VisualDensity(
                horizontal: -4.0,
              ),
              onPressed: textStyleFunction,
              icon: const ImageIcon(
                AssetImage('assets/sideBarIcons/text_style.png'),
                size: 20,
              ),
            ),
            // if (edit == false)
            //   const SizedBox(
            //     width: 10,
            //   )
          ],
        ),
      ),
      Visibility(
        visible: more,
        child: Row(
          children: [
            IconButton(
                visualDensity: const VisualDensity(
                  horizontal: -4.0,
                ),
                onPressed: moreFunction,
                icon: const Icon(
                  Icons.more_vert_rounded,
                  size: 22,
                )),
            const SizedBox(
              width: 5,
            )
          ],
        ),
      ),
      Visibility(
        visible: addButton,
        child: Padding(
          padding: const EdgeInsets.only(right: 9),
          child: GestureDetector(
            onTap: addButtonFunction,
            child: Container(
              padding:
                  const EdgeInsets.only(left: 5, right: 8, top: 5, bottom: 5),
              decoration: BoxDecoration(
                color: appColorYellow,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  const Icon(Icons.add, color: Colors.black, size: 16),
                  Text(
                    'Add',
                    style: setTextStyle(12, FontWeight.w500, Colors.black),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      Visibility(
        visible: addHint,
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 5)),
            onPressed: addHintFunction,
            child: Image.asset(
              'assets/icons/flashbulbOn.png',
              height: 25,
              color: appColorYellow,
            ),
        ),
      ),
      Visibility(
        visible: bookMark,
        child: Row(
          children: [
            IconButton(
              visualDensity: const VisualDensity(
                horizontal: -4.0,
              ),
              onPressed: bookMarkFunction,
              icon: const ImageIcon(
                AssetImage('assets/sideBarIcons/bookmark.png'),
                size: 20,
              ),
            ),
            if (edit == false)
              const SizedBox(
                width: 10,
              )
          ],
        ),
      ),
      Visibility(
        visible: highlights,
        child: Row(
          children: [
            IconButton(
              visualDensity: const VisualDensity(
                horizontal: -4.0,
              ),
              onPressed: highlightsFunction,
              icon: const ImageIcon(
                AssetImage('assets/sideBarIcons/highlight.png'),
                size: 20,
              ),
            ),
            if (edit == false)
              const SizedBox(
                width: 10,
              )
          ],
        ),
      ),
    ],
  );
}

func() {}

getBackButtonSliverAppBar(context, title,
    {search = false,
    searchFunction = func,
    more = false,
    moreFunction = func,
    addKnowledge = false,
    addKnowledgeFunction = func,
    addYellowActionableButton = false,
    addYellowButtonOnTap = func,
    addYellowButtonTitle = '',
    searchDelegate = false,
    courses = const [],
    categories = const []}) {
  return SliverAppBar(
    automaticallyImplyLeading: false,
    floating: true,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.white,
    systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.white, statusBarIconBrightness: Brightness.dark),
    // leading: Builder(builder: (context) {
    //   return Padding(
    //     padding: const EdgeInsets.all(5.0),
    //     child: IconButton(
    //       // onPressed: () => Scaffold.of(context).openDrawer(),
    //       onPressed: () => digitalLibraryBottomSheet(context),
    //       icon: const ImageIcon(
    //         AssetImage('assets/icons/menu.png'),
    //         size: 21,
    //       ),
    //     ),
    //   );
    // }),
    leading: Padding(
      padding: const EdgeInsets.all(10),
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
    title: Row(
      children: [
        Expanded(
          flex: 3,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              title,
              style: setTextStyle(19.0, FontWeight.w600),
            ),
          ),
          // child: SizedBox(
          //     height: 30,
          //     child: buildMarquee(title)),
        ),
        const SizedBox(
          width: 20,
        ),
      ],
    ),
    actions: [
      Visibility(
        visible: searchDelegate,
        child: IconButton(
            onPressed: () {
              showSearch(
                  context: context,
                  delegate: NurtureLabSearchDelegate(courses, categories));
            },
            icon: const ImageIcon(
              AssetImage('assets/icons/search.png'),
              size: 21,
            )),
      ),
      Visibility(
        visible: search,
        child: Row(
          children: [
            IconButton(
              visualDensity: const VisualDensity(
                horizontal: -4.0,
              ),
              onPressed: searchFunction,
              icon: Image.asset(
                'assets/icons/search.png',
                height: 22,
                scale: 1.8,
              ),
            ),
            if (more == false)
              const SizedBox(
                width: 10,
              )
          ],
        ),
      ),
      Visibility(
        visible: more,
        child: Row(
          children: [
            IconButton(
                visualDensity: const VisualDensity(
                  horizontal: -4.0,
                ),
                onPressed: () {},
                icon: const Icon(
                  Icons.more_vert_rounded,
                  size: 22,
                )),
            const SizedBox(
              width: 10,
            )
          ],
        ),
      ),
      Visibility(
        visible: addKnowledge,
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                backgroundColor: appColorYellow,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 8)),
            onPressed: addKnowledgeFunction,
            child: const Icon(
              Icons.add,
              color: Colors.black,
            )),
      ),
      Visibility(
        visible: addYellowActionableButton,
        child: Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: addYellowButtonOnTap,
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: appColorYellow,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.add,
                    color: Colors.black,
                    size: 20,
                  ),
                  Text(
                    'Add $addYellowButtonTitle',
                    style: setTextStyle(11, FontWeight.w500, Colors.black),
                  ),
                ],
              ),
            ),
          ),
        ),
      )
    ],
  );
}

Widget buildMarquee(title) {
  return Marquee(
    text: title,
    style: setTextStyle(19.0, FontWeight.w600),
    blankSpace: 20,
  );
}

getMenuAppBar(context) {
  return AppBar(
    automaticallyImplyLeading: false,
    backgroundColor: Colors.white,
    systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.white, statusBarIconBrightness: Brightness.dark),
    scrolledUnderElevation: 0,
    // toolbarHeight: 0,
    leading: Builder(builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(5.0),
        child: IconButton(
          // onPressed: () => Scaffold.of(context).openDrawer(),
          onPressed: () => digitalLibraryBottomSheet(context),
          icon: const ImageIcon(
            AssetImage('assets/icons/menu.png'),
            size: 21,
          ),
        ),
      );
    }),
    titleSpacing: 0,
    // title: Text(title, style: setTextStyle(17.0, FontWeight.w700, Colors.white),),
    actions: [
      Visibility(
        visible: true,
        child: IconButton(
          onPressed: () {},
          icon: const ImageIcon(
            AssetImage('assets/icons/search.png'),
            size: 21,
          ),
        ),
      ),
      Visibility(
        visible: true,
        child: IconButton(
            onPressed: () {},
            icon: ImageIcon(
              const AssetImage('assets/icons/notification.png'),
              color: appColorYellow,
              size: 21,
            )),
      ),
    ],
  );
}

getMenuSideAppBar(
  context,
  title, {
  search = false,
  searchFunction = func,
  more = false,
  moreFunction = func,
}) {
  return AppBar(
    automaticallyImplyLeading: false,
    backgroundColor: Colors.white,
    systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.white, statusBarIconBrightness: Brightness.dark),
    scrolledUnderElevation: 0,
    // toolbarHeight: 0,
    leading: Builder(builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(5.0),
        child: IconButton(
          onPressed: () => Scaffold.of(context).openDrawer(),
          // onPressed: () => digitalLibraryBottomSheet(context),
          icon: const ImageIcon(
            AssetImage('assets/icons/menu.png'),
            size: 21,
          ),
        ),
      );
    }),
    titleSpacing: 0,
    title: Text(
      title,
      style: setTextStyle(
        18.0,
        FontWeight.w600,
      ),
    ),
    actions: [
      Visibility(
        visible: search,
        child: IconButton(
          onPressed: searchFunction,
          icon: const ImageIcon(
            AssetImage('assets/icons/search.png'),
            size: 21,
          ),
        ),
      ),
      // Visibility(
      //   visible: true,
      //   child: IconButton(
      //       onPressed: () {},
      //       icon: ImageIcon(
      //         const AssetImage('assets/icons/notification.png'),
      //         color: appColorYellow,
      //         size: 21,
      //       )),
      // ),
      Visibility(
        visible: more,
        child: Row(
          children: [
            IconButton(
                visualDensity: const VisualDensity(
                  horizontal: -4.0,
                ),
                onPressed: moreFunction,
                icon: const Icon(
                  Icons.more_vert_rounded,
                  size: 22,
                )),
            const SizedBox(
              width: 5,
            )
          ],
        ),
      ),
    ],
  );
}
