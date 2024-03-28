import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/branchModels/branch.dart';
import 'package:caprics/screens/bottomNavigationBar/home_screen.dart';
import 'package:caprics/screens/bottomNavigationBar/media_screen.dart';
import 'package:caprics/screens/bottomNavigationBar/nurture_lab_screen.dart';
import 'package:caprics/screens/bottomNavigationBar/profile_screen.dart';
import 'package:caprics/services/nurtureLab/get_branches.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

class LandingScreen extends StatefulWidget {
  final dynamic landingIndex;
  const LandingScreen({this.landingIndex = 0, super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> with WidgetsBindingObserver {

  int _selectedIndex = 0;
  bool showNurtureLab =false, branchesFetched = false;
  late VideoPlayerController videoPlayerController;
  late ChewieController chewieController;
  bool videoDone = false;


  static List<Widget> navBarTitles = [];
  static List<Widget> navBarTitlesWithoutNurtureLab = [];
  static List<Widget> navBarIcons = [];
  static List<Widget> navBarIconsWithoutNurtureLab = [];
  bool showVideo = false;

  @override
  void initState() {
    // TODO: implement initState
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
    WidgetsBinding.instance.addObserver(this);
    _selectedIndex = widget.landingIndex;
    getBranches().then((branches) {
      for(Branch branch in branches) {
        if(branch.erpModules.contains('LMS')) {
          showNurtureLab = true;
          break;
        }
      }
      if(branches.isNotEmpty) {
        Constants.currentBranchId = branches[0].id;
      }
      branchesFetched = true;
      setState(() {});
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch(state) {
      case AppLifecycleState.resumed:
        debugPrint("app in resumed");
        break;
      case AppLifecycleState.inactive:
        debugPrint("app in inactive");
        break;
      case AppLifecycleState.paused:
        debugPrint("app in paused");
        break;
      case AppLifecycleState.detached:
        showVideo = true;
        setState(() {});
        debugPrint("app in detached");
        break;
      case AppLifecycleState.hidden:
        debugPrint("app in hidden");
        break;
      default:

    }
  }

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
  TextStyle selectedStyle = setTextStyle(14, FontWeight.w700), unselectedStyle = setTextStyle(13, FontWeight.w400);
  @override
  Widget build(BuildContext context) {
    navBarTitles = [
      bottomNavbarTitle(9, 0, 'Home'),
      bottomNavbarTitle(11, 1, 'Nurture Lab'),
      bottomNavbarTitle(11, 2, 'Media'),
      bottomNavbarTitle(9, 3, 'Profile'),
    ];
    navBarTitlesWithoutNurtureLab = [
      bottomNavbarTitle(10, 0, 'Home'),
      bottomNavbarTitle(10, 1, 'Media'),
      bottomNavbarTitle(10, 2, 'Profile'),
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
      body: Center(
        child: branchesFetched?
        (showNurtureLab?
        (!videoDone ?
        Chewie(
          controller: chewieController,
        ):
        const NurtureLabScreen()
        ) :
        const SizedBox.shrink()):
        // (showNurtureLab ?
        // navigationScreens.elementAt(_selectedIndex) :
        // navigationScreensWithoutNurtureLab.elementAt(_selectedIndex)) :
        getCircularProgressIndicator(),
      ),
      // bottomNavigationBar: branchesFetched?
      // Padding(
      //   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      //   child: Stack(
      //     clipBehavior: Clip.none,
      //     alignment: AlignmentDirectional.center,
      //     children: [
      //       Container(
      //         height: 60,
      //           decoration: BoxDecoration(
      //             border: Border.all(color: Colors.white),
      //             borderRadius: BorderRadius.circular(100),
      //             color: const Color.fromRGBO(248, 248, 248, 1),
      //             boxShadow: [
      //               BoxShadow(
      //                 color: Colors.grey.withOpacity(0.5),
      //                 offset: const Offset(1, 10),
      //                 blurRadius: 40,
      //                 spreadRadius: 1
      //               )
      //             ]
      //           ),
      //         child: Row(
      //           // crossAxisAlignment: CrossAxisAlignment.end,
      //           children: showNurtureLab? navBarTitles: navBarTitlesWithoutNurtureLab,
      //         ),
      //       ),
      //       Positioned(
      //         bottom: 30,
      //         left: 1,
      //         right: 1,
      //         child: SizedBox(
      //           height: 65,
      //           child: Row(
      //             children: showNurtureLab? navBarIcons: navBarIconsWithoutNurtureLab
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      // ) :
      // const SizedBox.shrink()
    );
  }



  bottomNavbarTitle(flex, position, title) {
    return Expanded(
        flex: flex,
        child: GestureDetector(
            onTap: (){
              _selectedIndex = position;
              if(position != (navBarTitles.length/2)) {
                Provider.of<FloatingPlayerWidgetProvider>(context, listen: false).setHeightOfBottomSheet(0);
              }
              setState(() {

              });
            },
            child: Text(title, textAlign: TextAlign.center,style: _selectedIndex==position?selectedStyle: unselectedStyle,)
        )
    );
  }

  bottomNavbarIcon(flex, position, imagePath) {
    return Expanded(
        flex: flex,
        child: _selectedIndex==position?
        Container(
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    offset: const Offset(0, 10),
                    blurRadius: 40,
                    spreadRadius: 1
                )
              ],
              color: const Color.fromRGBO(251, 251, 251, 1)
          ),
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
        ):
        const SizedBox.shrink()
    );
  }
}
