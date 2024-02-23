import 'package:caprics/screens/nurtureLab/myCourses/createCourse/topic/subtopic/content/add_content.dart';
import 'package:caprics/services/nurtureLab/myCourses/topic/subtopic/content/create_get_delete_tab.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/created_course_provider.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';

class AddTabs extends StatefulWidget {
  final String subtopicId, subtopicName;
  const AddTabs({super.key, required this.subtopicId, required this.subtopicName});

  @override
  State<AddTabs> createState() => _AddTabsState();
}

class _AddTabsState extends State<AddTabs> {
  List tabs = [];
  late final String subtopicId;
  TextEditingController tabNameController = TextEditingController();
  bool isTabsFetched = false;

  @override
  void initState() {
    super.initState();
    subtopicId = widget.subtopicId;
    getAllTab(context).then((val) {
      showSnackbar(context, 'Slide tabs to edit or delete.', duration: 2);
    });

  }

  getAllTab(context) async{
    // debugPrint('in get:');
    getTabs(context, subtopicId).then((val) {
      if(val == 'failed') {
        Navigator.pop(context);
      }
      tabs = val['tabs'];
      isTabsFetched = true;
      if(mounted) {
        setState(() {});
      }
    });
    return true;
  }

  @override
  void dispose() {
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: isTabsFetched?
      CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, widget.subtopicName,
              addYellowActionableButton: true,
              addYellowButtonTitle: 'Tab',
              addYellowButtonOnTap: openTabNameBottomSheet
          ),
          SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return Column(
                        children: [
                          Slidable(
                            key: const ValueKey(0),
                            startActionPane: ActionPane(
                              extentRatio: 0.11,
                              motion: const ScrollMotion(),
                              children: [
                                SlidableAction(
                                  onPressed: (context) {
                                    tabNameController = TextEditingController(text: tabs[index]['name']);
                                    openTabNameBottomSheet(newTab: false, tabIndex: index);
                                  },
                                  spacing: 0,
                                  backgroundColor: Colors.cyan,
                                  foregroundColor: Colors.white,
                                  icon: Icons.edit,
                                  padding: const EdgeInsets.all(0),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ],
                            ),
                            endActionPane: ActionPane(
                              extentRatio: 0.11,
                              motion: const ScrollMotion(),
                              children: [
                                SlidableAction(
                                  onPressed: (context) {
                                    // setState(() {
                                    //   isTabsFetched = false;
                                    // });
                                    deleteTab(context, tabs[index]['_id']).then((val) {
                                      if(val != 'failed') {
                                        getAllTab(context);
                                      }
                                    });
                                  },
                                  spacing: 0,
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                  icon: Icons.delete,
                                  padding: const EdgeInsets.all(0),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: GestureDetector(
                                onTap: () {
                                  nextScreen(
                                      context,
                                      AddContent(
                                        tabName: tabs[index]['name'],
                                        tabId: tabs[index]['_id'],
                                        subTopicName: widget.subtopicName,
                                        subtopicId: subtopicId
                                    )
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: Colors.grey.withOpacity(0.5)),
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.grey.withOpacity(0.4),
                                          offset: const Offset(0, 0),
                                          blurRadius: 5,
                                          spreadRadius: 1
                                      )
                                    ]
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(tabs[index]['name'], style: setTextStyle(18, FontWeight.w500),),
                                      const Icon(Icons.arrow_forward_ios_rounded)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 15)
                        ],
                      );
                    },
                childCount: tabs.length,
              )
          )
        ],
      ):
      getCircularProgressIndicator(),
    );
  }

  openTabNameBottomSheet({newTab = true, tabIndex = -1}) {
    if(newTab){
      tabNameController.clear();
    }
    showModalBottomSheet(
        context: context,
        useSafeArea: true,
        isScrollControlled: true,
        builder: (context) => Container(
              width: double.maxFinite,
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                  left: 20,
                  top: 20
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 15),
                  Text(
                    'Tab Name',
                    style: setTextStyle(18, FontWeight.w600),
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: TextFormField(
                      controller: tabNameController,
                      decoration: bottomSheetTextInputDecoration.copyWith(
                          hintText: 'Enter tab name'),
                    ),
                  ),
                  const SizedBox(height: 20),
                  bottomSheetsButton(context, 'Save', () {
                    Provider.of<CreatedCourseProvider>(context, listen: false).getCreatedCourses();
                    if(newTab) {
                      createOrUpdateTab(context, subtopicId, tabNameController.text).then((val) {
                        if(val!='failed') {
                          getAllTab(context);
                          tabNameController.clear();
                          Navigator.pop(context);
                        }
                      });
                    } else {
                      createOrUpdateTab(context, tabs[tabIndex]['_id'], tabNameController.text, isUpdate: true).then((val) {
                        if(val!='failed') {
                          getAllTab(context);
                          tabNameController.clear();
                          Navigator.pop(context);
                        }
                      });
                      // tabs[tabIndex] = tabNameController.text;
                    }

                    setState(() {});

                  })
                ],
              ),
            ),
    );
  }
}
