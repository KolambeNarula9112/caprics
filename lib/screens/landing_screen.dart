import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/bottomNavigationBar/home_screen.dart';
import 'package:caprics/screens/bottomNavigationBar/learning_lab_screen.dart';
import 'package:caprics/screens/bottomNavigationBar/profile_screen.dart';
import 'package:caprics/screens/bottomNavigationBar/school_screen.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {

  int _selectedIndex = 0;
  static List<dynamic> navigationScreens = [
    const HomeScreen(),
    const LearningLabScreen(),
    const SchoolScreen(),
    const ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getAppBar(),
      drawer: Drawer(
        // shape: Border.all(
        //     color: Colors.white,
        //     strokeAlign: BorderSide.strokeAlignOutside
        // ),
        child: Text('drawer'),
      ),
      body: Center(
        child: navigationScreens.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
                children: [
                  Expanded(
                      flex: 9,
                      child: GestureDetector(
                          // color: Colors.red,
                          onTap: (){
                            setState(() {
                              _selectedIndex = 0;
                            });
                          },
                          child: Text('Home', textAlign: TextAlign.center,))),
                  Expanded(
                      flex: 11,
                      child: GestureDetector(
                          // color: Colors.cyan,
                          onTap: (){
                            setState(() {
                              _selectedIndex = 1;
                            });
                          },
                          child: Text('Learning Lab', textAlign: TextAlign.center,))),
                  Expanded(
                      flex: 11,
                      child: GestureDetector(
                          // color: Colors.red,
                          onTap: (){
                            setState(() {
                              _selectedIndex = 2;
                            });
                          },
                          child: Text('School', textAlign: TextAlign.center,))),
                  Expanded(
                      flex: 9,
                      child: GestureDetector(
                          // color: Colors.cyan,
                          onTap: (){
                            setState(() {
                              _selectedIndex = 3;
                            });
                          },
                          child: Text('Profile', textAlign: TextAlign.center,))),
                ],
              ),
            ),
            Positioned(
              bottom: 30,
              left: 1,
              right: 1,
              child: Container(
                height: 65,
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                        flex: 9,
                        child: GestureDetector(
                          // color: Colors.red,
                          onTap: (){
                            setState(() {
                              _selectedIndex = 0;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      offset: const Offset(0, 0),
                                      blurRadius: 0,
                                      spreadRadius: 0
                                  )
                                ],
                                color: const Color.fromRGBO(251, 251, 251, 1)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: CircleAvatar(
                                backgroundColor: appColorYellow,
                                child: const ImageIcon(
                                    AssetImage('assets/bottomNavbar/home.png'),
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ),
                            ),
                          ),
                        ),),
                    Expanded(
                      flex: 11,
                      child: GestureDetector(
                        // color: Colors.cyan,
                        onTap: (){
                          setState(() {
                            _selectedIndex = 1;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    offset: const Offset(0, 0),
                                    blurRadius: 0,
                                    spreadRadius: 0
                                )
                              ],
                              color: const Color.fromRGBO(251, 251, 251, 1)
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: CircleAvatar(
                              backgroundColor: appColorYellow,
                              child: const ImageIcon(
                                AssetImage('assets/bottomNavbar/learningLab.png'),
                            size: 25,
                            color: Colors.white,
                          ),
                            ),
                          ),
                        ),
                      ),),
                    Expanded(
                      flex: 11,
                      child: GestureDetector(
                        // color: Colors.red,
                        onTap: (){
                          setState(() {
                            _selectedIndex = 2;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    offset: const Offset(0, 0),
                                    blurRadius: 0,
                                    spreadRadius: 0
                                )
                              ],
                              color: const Color.fromRGBO(251, 251, 251, 1)
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: CircleAvatar(
                              backgroundColor: appColorYellow,
                              child: const ImageIcon(
                                AssetImage('assets/bottomNavbar/school.png'),
                                size: 22,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),),
                    Expanded(
                      flex: 9,
                      child: GestureDetector(
                        // color: Colors.cyan,
                        onTap: (){
                          setState(() {
                            _selectedIndex = 3;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    offset: const Offset(0, 0),
                                    blurRadius: 0,
                                    spreadRadius: 0
                                )
                              ],
                              color: const Color.fromRGBO(251, 251, 251, 1)
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: CircleAvatar(
                              backgroundColor: appColorYellow,
                              child: const ImageIcon(
                                AssetImage('assets/bottomNavbar/profile.png'),
                                size: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),),
                  ]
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


  Widget bodyWithReturnArgs() {
    return SafeArea(
        child: Container(
          alignment: Alignment.center,
          child: Text('drawer'),
        ),
    );


  }
}
