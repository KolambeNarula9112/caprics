import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/branchModels/branch.dart';
import 'package:caprics/screens/bottomNavigationBar/home_screen.dart';
import 'package:caprics/screens/bottomNavigationBar/media_screen.dart';
import 'package:caprics/screens/bottomNavigationBar/nurture_lab_screen.dart';
import 'package:caprics/screens/bottomNavigationBar/profile_screen.dart';
import 'package:caprics/services/nurtureLab/get_branches.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class LandingScreen extends StatefulWidget {
  final dynamic landingIndex;
  const LandingScreen({this.landingIndex = 0, super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {

  int _selectedIndex = 0;
  bool showNurtureLab =false, branchesFetched = false;


  static List<Widget> navBarTitles = [];
  static List<Widget> navBarTitlesWithoutNurtureLab = [];
  static List<Widget> navBarIcons = [];
  static List<Widget> navBarIconsWithoutNurtureLab = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _selectedIndex = widget.landingIndex;
    getBranches().then((branches) {
      for(Branch branch in branches) {
        if(branch.erpModules.contains('LMS')) {
          showNurtureLab = true;
          break;
        }
      }
      branchesFetched = true;
      setState(() {});
    });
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
    debugPrint('in build');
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
        child: branchesFetched? (showNurtureLab
                  ? navigationScreens.elementAt(_selectedIndex)
                  : navigationScreensWithoutNurtureLab.elementAt(_selectedIndex))
              : getCircularProgressIndicator(),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: AlignmentDirectional.center,
          children: [
            Container(
              height: 60,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(100),
                  color: const Color.fromRGBO(248, 248, 248, 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      offset: const Offset(1, 10),
                      blurRadius: 40,
                      spreadRadius: 1
                    )
                  ]
                ),
              child: Row(
                // crossAxisAlignment: CrossAxisAlignment.end,
                children: showNurtureLab? navBarTitles: navBarTitlesWithoutNurtureLab,
              ),
            ),
            Positioned(
              bottom: 30,
              left: 1,
              right: 1,
              child: SizedBox(
                height: 65,
                child: Row(
                  children: showNurtureLab? navBarIcons: navBarIconsWithoutNurtureLab
                ),
              ),
            ),
          ],
        ),
      )
      // Container(
      //   decoration: BoxDecoration(
      //     boxShadow: [
      //       BoxShadow(
      //         color: Colors.grey.withOpacity(0.5),
      //         offset: const Offset(1, 30),
      //         blurRadius: 40,
      //         spreadRadius: 1
      //       )
      //     ]
      //   ),
      //   child: Padding(
      //     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      //     child: Stack(
      //       children: [
      //         Positioned(
      //           left: 1,
      //           right: 1,
      //           bottom: 10,
      //           child: ClipRRect(
      //             borderRadius: BorderRadius.circular(100),
      //             child: BottomNavigationBar(
      //               backgroundColor: Colors.white,
      //               unselectedItemColor: appColorBlack.withOpacity(0.5),
      //               unselectedLabelStyle: setTextStyle(14, FontWeight.w500),
      //               selectedItemColor: appColorBlack,
      //               selectedLabelStyle: setTextStyle(14, FontWeight.w900),
      //               type: BottomNavigationBarType.fixed,
      //               elevation: 20,
      //               showSelectedLabels: true,
      //               showUnselectedLabels: true,
      //               items: <BottomNavigationBarItem>[
      //                 BottomNavigationBarItem(
      //                   icon: SvgPicture.asset('assets/bottomNavbar/home.svg'),
      //                   activeIcon: Container(
      //                       decoration: BoxDecoration(
      //                         shape: BoxShape.circle,
      //                         boxShadow: [
      //                           BoxShadow(
      //                               color: Colors.grey.withOpacity(0.5),
      //                               offset: const Offset(0, 0),
      //                               blurRadius: 0,
      //                               spreadRadius: 0)
      //                         ],
      //                         color: const Color.fromRGBO(251, 251, 251, 1)
      //                       ),
      //                       child: Padding(
      //                         padding: const EdgeInsets.all(5.0),
      //                         child: CircleAvatar(
      //                             backgroundColor: appColorYellow,
      //                             child: SvgPicture.asset('assets/bottomNavbar/home.svg')
      //                         ),
      //                       )),
      //                   label: 'Home',
      //                 ),
      //                 BottomNavigationBarItem(
      //                   icon: SvgPicture.asset('assets/bottomNavbar/learningLab.svg'),
      //                   activeIcon: SvgPicture.asset('assets/bottomNavbar/learningLab.svg'),
      //                   label: 'Learning Lab  ',
      //                 ),BottomNavigationBarItem(
      //                   icon: SvgPicture.asset('assets/bottomNavbar/school.svg'),
      //                   activeIcon: SvgPicture.asset('assets/bottomNavbar/school.svg'),
      //                   label: 'School',
      //                 ),BottomNavigationBarItem(
      //                   icon: SvgPicture.asset('assets/bottomNavbar/profile.svg'),
      //                   activeIcon: SvgPicture.asset('assets/bottomNavbar/profile.svg'),
      //                   label: 'Profile',
      //                 ),
      //               ],
      //               currentIndex: _selectedIndex,
      //               onTap: (index){
      //                 setState(() {
      //                   _selectedIndex = index;
      //                 });
      //               },
      //             ),
      //           ),
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
    );
  }



  bottomNavbarTitle(flex, position, title) {
    return Expanded(
        flex: flex,
        child: GestureDetector(
            onTap: (){
              debugPrint('on tap: $_selectedIndex // $position');
              _selectedIndex = position;
              setState(() {

              });
              debugPrint('on tap: $_selectedIndex // $position');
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
