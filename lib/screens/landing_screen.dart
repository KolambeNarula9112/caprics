import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/branchModels/branch.dart';
import 'package:caprics/screens/bottomNavigationBar/home_screen.dart';
import 'package:caprics/screens/bottomNavigationBar/media_screen.dart';
import 'package:caprics/screens/bottomNavigationBar/nurture_lab_screen.dart';
import 'package:caprics/screens/bottomNavigationBar/profile_screen.dart';
import 'package:caprics/screens/noInternet/no_internet.dart';
import 'package:caprics/services/nurtureLab/get_branches.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:chewie/chewie.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

class LandingScreen extends StatefulWidget {
  final dynamic landingIndex;
  final bool showVideo;
  const LandingScreen(
      {this.landingIndex = 0, this.showVideo = false, super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  int _selectedIndex = 0;
  bool showNurtureLab = false, branchesFetched = false;
  late VideoPlayerController videoPlayerController;
  late ChewieController chewieController;
  bool videoDone = false;

  static List<Widget> navBarTitlesForProd = [];
  static List<Widget> navBarIconsForProd = [];

  static List<Widget> navBarTitles = [];
  static List<Widget> navBarTitlesWithoutNurtureLab = [];
  static List<Widget> navBarIcons = [];
  static List<Widget> navBarIconsWithoutNurtureLab = [];
  bool showVideo = false, connection = false;

  @override
  void initState() {
    super.initState();
    showVideo = widget.showVideo;
    videoDone = !widget.showVideo;
    debugPrint('in init video done $videoDone // show video $showVideo');
    videoPlayerController =
        VideoPlayerController.asset('assets/intro_video.mp4');
    chewieController = ChewieController(
        showControlsOnInitialize: false,
        showControls: false,
        autoPlay: true,
        autoInitialize: true,
        allowedScreenSleep: false,
        zoomAndPan: false,
        customControls: const CupertinoControls(
          backgroundColor: Colors.transparent,
          iconColor: Colors.white,
        ),
        videoPlayerController: videoPlayerController,
        aspectRatio: Constants.width / (Constants.height - 38));

    videoPlayerController.addListener(() {
      if (videoPlayerController.value.position ==
          videoPlayerController.value.duration) {
        videoPlayerController.dispose();
        chewieController.dispose();
        videoDone = true;
        if (mounted) {
          setState(() {});
        }
        debugPrint('video ended');
      }
    });
    _selectedIndex = widget.landingIndex;
    internetConnectivity().then((value) {
      if (connection) {
        getBranches(context).then((branches) {
          for (Branch branch in branches) {
            if ((branch.erpModules ?? []).contains('LMS')) {
              showNurtureLab = true;
              break;
            }
          }
          if (branches.isNotEmpty) {
            Constants.currentBranchId = branches[0].id;
          }
          branchesFetched = true;
          if (mounted) {
            setState(() {});
          }
        });
      } else {
        debugPrint('### Connected in else');
      }
    });
  }

  Future<void> internetConnectivity() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.mobile) {
      setState(() {
        connection = true;
      });
      debugPrint("### Connected to Mobile Network");
    } else if (connectivityResult == ConnectivityResult.wifi) {
      setState(() {
        connection = true;
      });
      debugPrint("### Connected to WiFi");
    } else {
      setState(() {
        connection = false;
      });
      debugPrint(
          "### Connected Unable to connect. Please Check Internet Connection");
    }
  }

  static List navigationScreensForProd = [
    const NurtureLabScreen(),
    const MediaScreen(),
  ];

  static List<dynamic> navigationScreens = [
    const HomeScreen(),
    const NurtureLabScreen(),
    const MediaScreen(),
    const ProfileScreen()
  ];

  static List<dynamic> navigationScreensWithoutNurtureLab = [
    const HomeScreen(),
    const MediaScreen(),
    const ProfileScreen()
  ];

  TextStyle selectedStyle = setTextStyle(14, FontWeight.w700),
      unselectedStyle = setTextStyle(14, FontWeight.w400);
  @override
  Widget build(BuildContext context) {
    navBarTitlesForProd = [
      bottomNavbarTitle(20, 0, 'Nurture Lab'),
      bottomNavbarTitle(20, 1, 'Digi Lab'),
    ];

    navBarTitles = [
      bottomNavbarTitle(9, 0, 'Home'),
      bottomNavbarTitle(11, 1, 'Nurture Lab'),
      bottomNavbarTitle(11, 2, 'Digi Lab'),
      bottomNavbarTitle(9, 3, 'Profile'),
    ];
    navBarTitlesWithoutNurtureLab = [
      bottomNavbarTitle(10, 0, 'Home'),
      bottomNavbarTitle(10, 1, 'Digi Lab'),
      bottomNavbarTitle(10, 2, 'Profile'),
    ];

    navBarIconsForProd = [
      bottomNavbarIcon(20, 0, 'assets/bottomNavbar/nurtureLab.png'),
      bottomNavbarIcon(20, 1, 'assets/bottomNavbar/media.png'),
    ];

    navBarIcons = [
      bottomNavbarIcon(9, 0, 'assets/bottomNavbar/home.png'),
      bottomNavbarIcon(11, 1, 'assets/bottomNavbar/nurtureLab.png'),
      bottomNavbarIcon(11, 2, 'assets/bottomNavbar/media.png'),
      bottomNavbarIcon(9, 3, 'assets/bottomNavbar/profile.png'),
    ];
    navBarIconsWithoutNurtureLab = [
      bottomNavbarIcon(10, 0, 'assets/bottomNavbar/home.png'),
      bottomNavbarIcon(10, 1, 'assets/bottomNavbar/media.png'),
      bottomNavbarIcon(10, 2, 'assets/bottomNavbar/profile.png'),
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: (!videoDone && showVideo)
              ? Chewie(controller: chewieController)
              : connection
                  ? branchesFetched
                      ? (Constants.prod
                          ? (showNurtureLab
                                  ? navigationScreensForProd.elementAt(
                                      _selectedIndex) // NurtureLabScreen() //
                                  : const MediaScreen()
                              // : Center(
                              //             child: Padding(
                              //               padding: const EdgeInsets.symmetric(horizontal: 50),
                              //               child: Column(
                              //                 mainAxisSize: MainAxisSize.min,
                              //                 children: [
                              //                   RichText(
                              //                     textAlign: TextAlign.center,
                              //                     text: TextSpan(
                              //                         text: 'You do not have access to the ',
                              //                         style: setTextStyle(18, FontWeight.w600),
                              //                         children: [
                              //                           TextSpan(
                              //                             text: '"LMS module". ',
                              //                             style: setTextStyle(18, FontWeight.w600).copyWith(
                              //                                     fontStyle: FontStyle.italic)
                              //                           ),
                              //                           TextSpan(
                              //                             text: 'Please contact you branch for the access.',
                              //                             style: setTextStyle(18, FontWeight.w600))
                              //                         ]
                              //                     ),
                              //                   ),
                              //                   const SizedBox(height: 40),
                              //                   ElevatedButton(
                              //                       onPressed: () {
                              //                         Constants.singOut(context);
                              //                       },
                              //                       child: Text(
                              //                         'Sign Out',
                              //                         style: setTextStyle(14, FontWeight.w600),
                              //                       )
                              //                   )
                              //                 ],
                              //               ),
                              //             ),
                              //         )
                              )
                          : (showNurtureLab
                              ? navigationScreens.elementAt(_selectedIndex)
                              : navigationScreensWithoutNurtureLab
                                  .elementAt(_selectedIndex)))
                      : getCircularProgressIndicator()
                  : const NoInternet(),
        ),
      ),
      // bottomNavigationBar: (Constants.prod && !showNurtureLab)?
      // null:
      // (branchesFetched && videoDone?
      // Padding(
      //   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      //   child: Stack(
      //     clipBehavior: Clip.none,
      //     alignment: AlignmentDirectional.center,
      //     children: [
      //       Container(
      //         height: 60,
      //         decoration: BoxDecoration(
      //             border: Border.all(color: Colors.white),
      //             borderRadius: BorderRadius.circular(100),
      //             color: const Color.fromRGBO(248, 248, 248, 1),
      //             boxShadow: [
      //               BoxShadow(
      //                   color: Colors.grey.withOpacity(0.5),
      //                   offset: const Offset(1, 10),
      //                   blurRadius: 40,
      //                   spreadRadius: 1
      //               )
      //             ]
      //         ),
      //         child: Row(
      //           // crossAxisAlignment: CrossAxisAlignment.end,
      //           children: showNurtureLab? (Constants.prod? navBarTitlesForProd : navBarTitles): navBarTitlesWithoutNurtureLab,
      //         ),
      //       ),
      //       Positioned(
      //         bottom: 30,
      //         left: 1,
      //         right: 1,
      //         child: SizedBox(
      //           height: 65,
      //           child: Row(
      //               children: showNurtureLab? (Constants.prod? navBarIconsForProd: navBarIcons): navBarIconsWithoutNurtureLab
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      // ) :
      // const SizedBox.shrink()
      // )
    );
  }

  bottomNavbarTitle(flex, position, title) {
    return Expanded(
        flex: flex,
        child: GestureDetector(
            onTap: () {
              _selectedIndex = position;
              if (position != (navBarTitles.length / 2)) {
                Provider.of<FloatingPlayerWidgetProvider>(context,
                        listen: false)
                    .setHeightOfBottomSheet(0);
              }
              setState(() {});
            },
            child: Text(
              title,
              textAlign: TextAlign.center,
              style:
                  _selectedIndex == position ? selectedStyle : unselectedStyle,
            )));
  }

  bottomNavbarIcon(flex, position, imagePath) {
    return Expanded(
        flex: flex,
        child: _selectedIndex == position
            ? Container(
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          offset: const Offset(0, 10),
                          blurRadius: 40,
                          spreadRadius: 1)
                    ],
                    color: const Color.fromRGBO(251, 251, 251, 1)),
                child: Padding(
                  padding: const EdgeInsets.all(3),
                  child: CircleAvatar(
                    backgroundColor: appColorYellow,
                    child: ImageIcon(
                      AssetImage(imagePath),
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              )
            : const SizedBox.shrink());
  }
}
