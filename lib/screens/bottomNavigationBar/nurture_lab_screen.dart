import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/categoryModels/assigned_courses_all_categories.dart';
import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/screens/nurtureLab/nurture_lab_search_delegate.dart';
import 'package:caprics/screens/nurtureLab/qrScan/qr_scanner.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/get_categories.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/bottomSheets/home/digital_library_bottom_sheet.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/nurtureLab/assignedCourses/assigned_courses.dart';
import 'package:caprics/widgets/nurtureLab/my_courses.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/textWidgets/tab_bar_text.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:caprics/models/branchModels/branch.dart';
import 'package:caprics/services/nurtureLab/get_branches.dart';
import 'package:caprics/models/courseModels/course.dart';

class NurtureLabScreen extends StatefulWidget {
  const NurtureLabScreen({super.key});

  @override
  State<NurtureLabScreen> createState() => _NurtureLabScreenState();
}

class _NurtureLabScreenState extends State<NurtureLabScreen>
    with TickerProviderStateMixin {
  late TabController tabController;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  Barcode? result;
  QRViewController? controller;

  String selectedBranch = '';
  List<Branch> branchList = [];
  bool branchesFetched = false;
  int currentBranch = 0;
  List<CourseModel> courses = [];
  List<CourseCategoryModel> categories = [];

  @override
  void initState() {
    super.initState();
    courses = [];
    categories = [];
    getBranches(context).then((list) {
      branchList = list;
      branchesFetched = true;
      selectedBranch = branchList[currentBranch].shortNickName ?? '';
      Constants.currentBranchId = branchList[currentBranch].id;
      Constants.isCapricsOffered = branchList[currentBranch].isCapricsOffered;
      tabController = TabController(
        length: branchList[currentBranch].isCapricsOffered ? 2 : 1,
        vsync: this,
      );
      getCoursesForSearchDelegate();
      // debugPrint("BRANCHES: $branchList $branchesFetched");
      if (mounted) {
        setState(() {});
      }
    });
  }

  getCoursesForSearchDelegate() {
    List<String> uniqueCategories = [];
    categories = [];
    courses = [];
    Constants.sections = [];
    getCategories().then((value) {
      for (var assignedCourse in value) {
        if (assignedCourse.bundle != null) {
          for (var category in assignedCourse.bundle!.courseCategoryIds) {
            if (!uniqueCategories.contains(category.id)) {
              categories.add(category);
              uniqueCategories.add(category.id);
            }
          }
          for (var course in assignedCourse.bundle!.courses) {
            if (!courses.contains(course)) {
              courses.add(course);
            }
          }
        }
        for (SectionAccessModel section
            in (assignedCourse.sectionsAccess ?? [])) {
          if (section.teacherId == Constants.userIdValue) {
            if (assignedCourse.bundle != null) {
              Constants.sections.add({assignedCourse.bundle!.id: section});
            }
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: getBackButtonAppBar(context, 'Courses'),
      body: SafeArea(
        child: branchesFetched
            ? NestedScrollView(
                floatHeaderSlivers: true,
                headerSliverBuilder: (context, innerBoxIsScrolled) => [
                  SliverAppBar(
                    automaticallyImplyLeading: false,
                    floating: true,
                    scrolledUnderElevation: 0,
                    backgroundColor: Colors.white,
                    systemOverlayStyle: const SystemUiOverlayStyle(
                        statusBarColor: Colors.white,
                        statusBarIconBrightness: Brightness.dark),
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
                    title: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            '',
                            style: setTextStyle(19.0, FontWeight.w600),
                          ),
                        ),
                        const Expanded(child: SizedBox()),
                      ],
                    ),
                    actions: [
                      if (branchesFetched)
                        Row(
                          children: [
                            IconButton(
                                onPressed: () {
                                  showSearch(
                                      context: context,
                                      delegate: NurtureLabSearchDelegate(
                                          courses, categories));
                                },
                                icon: const ImageIcon(
                                  AssetImage('assets/icons/search.png'),
                                  size: 21,
                                )),
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: PopupMenuButton(
                                surfaceTintColor: Colors.white,
                                position: PopupMenuPosition.under,
                                child: DecoratedBox(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: const Color.fromRGBO(
                                                26, 35, 47, 0.2),
                                            width: 1)
                                        // shape: BoxShape.circle
                                        ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10,
                                          right: 5,
                                          top: 5,
                                          bottom: 5),
                                      child: Row(
                                        children: [
                                          Text(
                                            selectedBranch,
                                            style: setTextStyle(
                                                12,
                                                FontWeight.w400,
                                                const Color.fromRGBO(
                                                    21, 22, 23, 0.7)),
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          const Icon(
                                            Icons.keyboard_arrow_down_rounded,
                                            size: 20,
                                          )
                                        ],
                                      ),
                                    )),
                                onSelected: (val) {
                                  selectedBranch = val;
                                  Constants.currentBranchId =
                                      branchList[currentBranch].id;
                                  Constants.isCapricsOffered =
                                      branchList[currentBranch]
                                          .isCapricsOffered;
                                  (branchList[currentBranch].erpModules ?? [])
                                      .contains('LMS');
                                  tabController = TabController(
                                    length: branchList[currentBranch]
                                            .isCapricsOffered
                                        ? 2
                                        : 1,
                                    vsync: this,
                                  );
                                  getCoursesForSearchDelegate();
                                  setState(() {});
                                },
                                itemBuilder: (context) {
                                  return branchList.map((branch) {
                                    return PopupMenuItem(
                                      height: 40,
                                      value: branch.shortNickName,
                                      child: Text(
                                        branch.shortNickName ?? '',
                                        style:
                                            setTextStyle(14.0, FontWeight.w400),
                                      ),
                                      onTap: () {
                                        currentBranch =
                                            branchList.indexOf(branch);
                                        setState(() {});
                                        // debugPrint('current branch: $currentBranch');
                                      },
                                    );
                                  }).toList();
                                },
                              ),
                            ),
                            if (branchList[currentBranch].isCapricsOffered)
                              GestureDetector(
                                  onTap: () {
                                    nextScreen(context, const QRScanner());
                                  },
                                  child: Image.asset(
                                    'assets/icons/QR.png',
                                    height: 40,
                                  )),
                            const SizedBox(width: 10)
                          ],
                        ),
                    ],
                  )
                ],
                body: ((branchList[currentBranch].erpModules ?? [])
                        .contains('LMS')
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: Constants.prod
                            ? [Flexible(child: AssignedCourses())]
                            : [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      left: 20, right: 20, bottom: 10),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: appColorYellow.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                    child: TabBar(
                                        controller: tabController,
                                        splashFactory: NoSplash.splashFactory,
                                        dividerColor: Colors.transparent,
                                        indicatorColor: Colors.transparent,
                                        indicatorWeight: 0.1,
                                        padding: const EdgeInsets.all(5),
                                        labelPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 0),
                                        labelColor: Colors.black,
                                        labelStyle:
                                            setTextStyle(12, FontWeight.w600),
                                        unselectedLabelStyle:
                                            setTextStyle(12, FontWeight.w400),
                                        indicatorSize: TabBarIndicatorSize.tab,
                                        indicator: BoxDecoration(
                                            color: appColorYellow,
                                            borderRadius:
                                                BorderRadius.circular(100)),
                                        onTap: (index) {
                                          setState(() {});
                                        },
                                        tabs: Constants.isCapricsOffered
                                            ? [
                                                tabBarText('Assigned Courses',
                                                    0, tabController.index),
                                                tabBarText('My Courses', 1,
                                                    tabController.index),
                                              ]
                                            : [
                                                tabBarText('My Courses', 0,
                                                    tabController.index),
                                              ]),
                                  ),
                                ),
                                Flexible(
                                  child: TabBarView(
                                    controller: tabController,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    children: Constants.isCapricsOffered
                                        ? [
                                            AssignedCourses(),
                                            MyCourses(),
                                          ]
                                        : [
                                            MyCourses(),
                                          ],
                                  ),
                                )
                              ],
                      )
                    : Center(
                        child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50),
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                              text: 'You do not have access to the ',
                              style: setTextStyle(18, FontWeight.w600),
                              children: [
                                TextSpan(
                                    text: '"LMS module". ',
                                    style: setTextStyle(18, FontWeight.w600)
                                        .copyWith(fontStyle: FontStyle.italic)),
                                TextSpan(
                                    text:
                                        'Please contact you branch for the access.',
                                    style: setTextStyle(18, FontWeight.w600))
                              ]),
                        ),
                      ))),
              )
            : Center(child: getCircularProgressIndicator()),
      ),
    );
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
