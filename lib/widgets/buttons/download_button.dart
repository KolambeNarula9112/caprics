import 'dart:isolate';
import 'dart:math';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/helperFunctions/offlineSync/download_course_data.dart';
import 'package:caprics/stateManagementProviders/downloads/downloaded_courses_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:storage_space/storage_space.dart';

class DownloadButton extends StatefulWidget {
  final String courseId, gradeName, subjectName, subjectColorCode;
  final Map<String, dynamic> courseCategory;
  final List<String> topicDurationAliases;
  const DownloadButton({super.key, required this.courseId, required this.gradeName, required this.subjectName, required this.subjectColorCode, required this.courseCategory, required this.topicDurationAliases});

  @override
  State<DownloadButton> createState() => _DownloadButtonState();
}

class _DownloadButtonState extends State<DownloadButton> {

  bool tapped = false;
  List<String> downloadedCoursesIds = [];
  int availableStorage = 0;

  callbackFunction() {
    tapped = false;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getSpace();
  }

  getSpace() async {
    StorageSpace storageSpace = await getStorageSpace(
      lowOnSpaceThreshold: 2 * 1024 * 1024 * 1024, // 2GB
      fractionDigits: 1,
    );
    availableStorage = min(5368709120, storageSpace.free);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DownloadedCoursesProvider>(
      builder: (context, value, child) {
        for(var course in value.downloadedCourses) {
          downloadedCoursesIds.add(course.id!);
        }
        return IconButton(
            visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
            padding: EdgeInsets.zero,
            onPressed: tapped? (){}: () async {
              if(Constants.downloadingCourse) {
                showSnackbar(context, 'Already downloading a course!. Please wait while it finishes.');
              } else {
                if(Constants.totalStorage > availableStorage && !downloadedCoursesIds.contains(widget.courseId)) {
                  showSnackbar(context, 'No storage available!');
                } else {
                  // tapped = true;
                  // setState(() {});
                  value.setTapped(true);
                  bool stat = await downloadCourseData(
                      context,
                      courseId: widget.courseId,
                      gradeName: widget.gradeName,
                      subjectName: widget.subjectName,
                      subjectColorCode: widget.subjectColorCode,
                      courseCategory: widget.courseCategory,
                      topicDurationAliases: widget.topicDurationAliases,
                      callbackFunc: callbackFunction
                  );
                  value.setTapped(false);
                  value.getDownloadedCourses();
                  // setState(() {
                  //   tapped = stat;
                  //
                  // });
                  // try {
                  //   final receivePort = ReceivePort();
                  //   await Isolate.spawn(
                  //       runIsolateToDownloadData,
                  //       [
                  //         receivePort.sendPort,
                  //         RootIsolateToken.instance!,
                  //         widget.courseId,
                  //         widget.gradeName,
                  //         widget.subjectName,
                  //         widget.subjectColorCode,
                  //         widget.courseCategory,
                  //         widget.topicDurationAliases,
                  //         // callbackFunction
                  //       ],
                  //
                  //   );
                  //   receivePort.listen((stat) {
                  //     setState(() {
                  //       tapped = stat;
                  //       Provider.of<DownloadedCoursesProvider>(context, listen: false).getDownloadedCourses();
                  //     });
                  //   });
                  // } catch (e) {
                  //   Exception(e);
                  //   showSnackbar(context, 'Download failed!');
                  //   setState(() {
                  //     tapped = false;
                  //   });
                  // }

                  // downloadCourseData(
                  //     context,
                  //     courseId: widget.courseId,
                  //     gradeName: widget.gradeName,
                  //     subjectName: widget.subjectName,
                  //     subjectColorCode: widget.subjectColorCode,
                  //     courseCategory: widget.courseCategory,
                  //     topicDurationAliases: widget.topicDurationAliases,
                  //     callbackFunc: callbackFunction
                  // );
                }
              }
            },
            icon: Container(
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: downloadedCoursesIds.contains(widget.courseId)? appColorYellow: Colors.grey.withOpacity(0.3)
                ),
                padding: const EdgeInsets.all(6),
                alignment: Alignment.center,
                child: value.tapped?
                SizedBox(
                    height: 20,
                    width: 20,
                    child: getCircularProgressIndicator()
                ):
                (downloadedCoursesIds.contains(widget.courseId)?
                const Icon(Icons.check, color: Colors.white, size: 18)  :
                const Icon(Icons.download_sharp, color: Colors.white, size: 18)
                )
                //
            )
        );
      }
    );
  }
}

runIsolateToDownloadData(List args) async {
  BackgroundIsolateBinaryMessenger.ensureInitialized(args[1]);
  SendPort sendPort = args[0];
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  if(sharedPreferences.getString(Constants.accessToken) != null) {
    Constants.accessTokenValue = sharedPreferences.getString(Constants.accessToken)!;
  }
  String courseId = args[2],
      gradeName = args[3],
      subjectName = args[4],
      subjectColorCode = args[5];
  Map<String, dynamic> courseCategory = args[6];
  List<String> topicDurationAliases = args[7];
  // Function callbackFunc = args[8];
  // await Future.delayed(const Duration(seconds: 10));
  // bool stat = await downloadCourseData(
  //     // context,
  //     courseId: courseId,
  //     gradeName: gradeName,
  //     subjectName: subjectName,
  //     subjectColorCode: subjectColorCode,
  //     courseCategory: courseCategory,
  //     topicDurationAliases: topicDurationAliases,
  //     // callbackFunc: callbackFunction
  // );
  debugPrint('!@#!@# Isolate done running');
  // sendPort.send(stat);
}
