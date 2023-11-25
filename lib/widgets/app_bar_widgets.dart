import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/landing_screen.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

AppBar appBar = AppBar(
  automaticallyImplyLeading: false,
  systemOverlayStyle: const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark),
  toolbarHeight: 0,
  scrolledUnderElevation: 0,
);

getBackButtonAppBar(context, title) {
    return AppBar(
      backgroundColor: Colors.white,
      automaticallyImplyLeading: false,
      systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.white,
          statusBarIconBrightness: Brightness.dark
      ),
      scrolledUnderElevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(10.0),
        child: IconButton(
          onPressed: (){
            if (Navigator.of(context).canPop()) {
              Navigator.pop(context);
            } else {
              nextScreenReplacement(context, const LandingScreen(landingIndex: 0,));
            }
          },
          // onPressed: (){Navigator.pop(context);},
          icon: SvgPicture.asset('assets/icons/backArrow.svg', height: 22,),
        ),
      ),
      titleSpacing: 0,
      title: Text(title, style: setTextStyle(19, FontWeight.w700),),
    );
  }

getBackButtonSliverAppBar(context, title) {
  return SliverAppBar(
    automaticallyImplyLeading: false,
    floating: true,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.white,
    systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark
    ),
    leading: Padding(
      padding: const EdgeInsets.all(10.0),
      child: IconButton(
        onPressed: (){
          if (Navigator.of(context).canPop()) {
            Navigator.pop(context);
          } else {
            nextScreenReplacement(context, const LandingScreen(landingIndex: 0,));
          }
        },
        icon: SvgPicture.asset('assets/icons/backArrow.svg', height: 22,),
      ),
    ),
    titleSpacing: 0,
    title: Text(title, style: setTextStyle(17.0, FontWeight.w700),),
  );

}

getMenuAppBar(context){
  return AppBar(
    automaticallyImplyLeading: false,
    backgroundColor: Colors.white,
    systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark
    ),
    scrolledUnderElevation: 0,
    // toolbarHeight: 0,
    leading: Builder(
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(5.0),
          child: IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: const ImageIcon(
              AssetImage('assets/icons/menu.png'),
              size: 21,
            ),
          ),
        );
      }
    ),
    titleSpacing: 0,
    // title: Text(title, style: setTextStyle(17.0, FontWeight.w700, Colors.white),),
    actions: [
      Visibility(
        visible: true,
        child: IconButton(
          onPressed: (){},
          icon: const ImageIcon(
            AssetImage('assets/icons/search.png'),
            size: 21,
          ),
        ),
      ),
      Visibility(
        visible: true,
        child: IconButton(
            onPressed: (){},
            icon: ImageIcon(
              const AssetImage('assets/icons/notification.png'),
              color: appColorYellow,
              size: 21,
            )
        ),
      ),
    ],
  );
}