import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/screens/monitor_progress/subjectprogress.dart';
import 'package:caprics/stateManagementProviders/media/monitor_progress_provider.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:multi_dropdown/multiselect_dropdown.dart';
import 'package:provider/provider.dart';

import '../../utility/constants.dart';
import 'common_widgets.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({Key? key}) : super(key: key);

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {

  // String? dropdownValue;

  List<String> branchID = <String>['Branch 1','Branch 2','Branch 3','Branch 4','Branch 5','Branch 6','Branch 7','Branch 8','Branch 9','Branch 0',];
  List<String> branchName = <String>['Branch 1','Branch 2','Branch 3','Branch 4','Branch 5','Branch 6','Branch 7','Branch 8','Branch 9','Branch 0',];
  List<double> branchProgress = <double>[0.235, 0.593, 0.294, 0.78, 0.566, 0.3467, 0.732, 0.378, 0.475, 0.677 ];
  List<bool> selected = <bool>[false, false, false, false, false, false, false, false, false, false ];
  List<Color> color = <Color>[
    const Color(0xFF123456),
    const Color(0xFF963A89),
    const Color(0xFFAB346D),
    const Color(0xFF12BA56),
    const Color(0xFFAC45D1),
    const Color(0xFF4AB8D1),
    const Color(0xFFAA34B8),
    const Color(0xFF12ABDC),
    const Color(0xFF98BCDA),
    const Color(0xFF98BCDA),
  ];

  final CarouselController _branchCarouselController = CarouselController();
  final CarouselController _classCarouselController = CarouselController();

  ValueNotifier<int> branchCarouselPage = ValueNotifier<int>(0);
  ValueNotifier<int> classCarouselPage = ValueNotifier<int>(0);

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider = context.read<MonitorProgressProvider>();
      if(provider.grades == null || provider.grades!.isEmpty){
        provider.fetchGrades();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MonitorProgressProvider>();
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      body: provider.gradesError != null
          ?
      Center(
        child: Text(provider.gradesError!),
      )
          :
      provider.grades == null
          ?
      const Center(child: CircularProgressIndicator(),)
          :
      Column(
        children: [
          commonAppBar(provider.isPrimary ? 'Primary Progress':'Pre - Primary Progress'),
          Text(provider.grades!.length.toString()+ 'Grades fetched'),

          // SelectableText(Constants.userIdValue),
          Container(
            margin: const EdgeInsets.all(20),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: SizedBox(
                    height: 40,
                    child: MultiSelectDropDown(
                      onOptionSelected: (v){
                        for (var element in v) {
                          print(element.value! +' || '+ element.label);
                        }
                      },
                      options: List.generate(
                        provider.grades!.length,
                        (index) {
                          return ValueItem(
                            label: provider.grades![index].gradeName,
                            value: provider.grades![index].gradeId
                          );
                        })
                    ),
                  ),
                ),
                // Expanded(
                //   child: Container(
                //     height: 40,
                //     padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                //     decoration: BoxDecoration(
                //       borderRadius: BorderRadius.circular(10),
                //       border: Border.all(color: const Color(0xFFC7C7C7))
                //     ),
                //     child: DropdownButton<String>(
                //       isExpanded: true,
                //       value: provider.currentGrade,//dropdownValue,
                //       underline: const SizedBox.shrink(),
                //       items: provider.grades!.map((GradeModel grade) {
                //         return DropdownMenuItem<String>(
                //           value: grade.gradeId,
                //           child: Row(
                //             children: [
                //               Checkbox(
                //                 value: provider.toViewBranch[grade.gradeId],
                //                 tristate: false,
                //                 onChanged: (k){
                //                   provider.toggleBranchSelection(grade.gradeId, k);
                //                   provider.nl();
                //                 }
                //               ),
                //               Text(grade.gradeName),
                //             ],
                //           ),
                //         );
                //       }).toList(),
                //       onChanged: (val) {
                //         provider.setCurrentGrade(val);
                //         provider.nl();
                //         // setState(() {
                //         //   dropdownValue = val;
                //         // });
                //       },
                //     ),
                //   ),
                // ),
                hGap(20),
                ElevatedButton.icon(
                    onPressed: (){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appColorYellow,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      )
                    ),
                    icon: const Icon(Icons.compare_arrows, color: Colors.black,),
                    label: const Text('Switch', style: TextStyle(color: Colors.black),)
                )
              ],
            ),
          ),
          CarouselSlider(
            carouselController: _branchCarouselController,
            items: List.generate((branchID.length / 3 ).ceil(), (int i){
              return Container(
                width: MediaQuery.of(context).size.width,
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: branchCard(
                        branchId: branchID[i*3],
                        branchName: branchName[i*3],
                        progress: branchProgress[i*3],
                        isSelected: selected[i*3],
                        color: color[i*3]
                      ),
                    ),
                    if (i*3 + 1 < branchID.length)
                      Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: branchCard(
                          branchId: branchID[i*3+1],
                          branchName: branchName[i*3+1],
                          progress: branchProgress[i*3+1],
                          isSelected: selected[i*3+1],
                          color: color[i*3+1]
                        ),
                      ),
                    if (i*3 + 2 < branchID.length)
                      branchCard(
                        branchId: branchID[i*3+2],
                        branchName: branchName[i*3+2],
                        progress: branchProgress[i*3+2],
                        isSelected: selected[i*3+2],
                        color: color[i*3+2]
                      ),
                  ],
                ),
              );
            }),
            options: CarouselOptions(
              height: 130,
              viewportFraction: 1,
              autoPlay: true,
              onPageChanged: (i, _){
                branchCarouselPage.value = i;
              }
            ),
          ),
          ValueListenableBuilder<int>(
            valueListenable: branchCarouselPage,
            builder: (context, val, _){
              return DotsIndicator(
                dotsCount: (branchID.length / 3 ).ceil(),
                position: val,
                decorator: const DotsDecorator(
                  color: Color(0x40000000),
                  activeColor: Color(0xFF000000),
                  size: Size(5,5),
                  activeSize: Size(7,7),
                ),
                onTap: (i){
                  _branchCarouselController.jumpToPage(i);
                },
              );
            }
          ),
          const Padding(
            padding: EdgeInsets.all(20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                  'Selected Branch Name',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                  ),
              ),
            ),

          ),

          CarouselSlider(
            carouselController: _classCarouselController,
            items: List.generate((branchID.length / 3 ).ceil(), (int i){
              return Container(
                width: MediaQuery.of(context).size.width,
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: classCard(
                          classId: branchID[i*3],
                          className: branchName[i*3],
                          progress: branchProgress[i*3],
                          isSelected: selected[i*3],
                          color: color[i*3],
                      ),
                    ),
                    if (i*3 + 1 < branchID.length)
                      Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: classCard(
                            classId: branchID[i*3+1],
                            className: branchName[i*3+1],
                            progress: branchProgress[i*3+1],
                            isSelected: selected[i*3+1],
                            color: color[i*3+1]
                        ),
                      ),
                    if (i*3 + 2 < branchID.length)
                      classCard(
                          classId: branchID[i*3+2],
                          className: branchName[i*3+2],
                          progress: branchProgress[i*3+2],
                          isSelected: selected[i*3+2],
                          color: color[i*3+2]
                      ),
                  ],
                ),
              );
            }),
            options: CarouselOptions(
                height: 130,
                viewportFraction: 1,
                autoPlay: true,
                onPageChanged: (i, _){
                  classCarouselPage.value = i;
                }
            ),
          ),
          ValueListenableBuilder<int>(
              valueListenable: classCarouselPage,
              builder: (context, val, _){
                return DotsIndicator(
                  dotsCount: (branchID.length / 3 ).ceil(),
                  position: val,
                  decorator: const DotsDecorator(
                    color: Color(0x40000000),
                    activeColor: Color(0xFF000000),
                    size: Size(5,5),
                    activeSize: Size(7,7),
                  ),
                  onTap: (i){
                    _classCarouselController.jumpToPage(i);
                  },
                );
              }
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                Text(
                  'Selected Class Name',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Spacer(),
                Icon(Icons.chevron_left, color: Colors.black,),
                Text('Lesson Plan', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),),
                Icon(Icons.chevron_right, color: Colors.black,),
              ],
            ),
          ),

          if(provider.isPrimary)
            Container(
              height: 40,
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFC7C7C7))
              ),
              child: DropdownButton<String>(
                isExpanded: true,
                value: provider.currentSubject,
                underline: const SizedBox.shrink(),
                items: <String>['A', 'B', 'C', 'D'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (val) {
                  provider.setCurrentSubject(val);
                  // setState(() {
                  //   dropdownValue = val;
                  // });
                },
              ),
            ),

          Expanded(
            child: ListView.builder(
              itemCount: branchID.length,
              shrinkWrap: true,
              padding: EdgeInsets.all(20),
              itemBuilder: (context, index){
                return GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SubjectProgress()));
                  },
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow : const [
                          BoxShadow(
                              offset: Offset(0,3),
                              blurRadius: 6,
                              color: Color(0x40000029)
                          ),
                        ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Section $index', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                        vGap(20),
                        Stack(
                          children: [
                            LinearProgressIndicator(
                              value: branchProgress[index],
                              color: color[index],//Colors.red,
                              backgroundColor: Colors.grey[400],
                              minHeight: 20,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            Positioned(
                              left: 20,
                              child: Text('${(branchProgress[index]*100).toStringAsFixed(1)}%', style: TextStyle(fontSize: 14),),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              }
            ),
          ),

        ],
      ),
    );
  }
}