import 'dart:developer';

import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/monitor_progress/subjectprogress.dart';
import 'package:caprics/stateManagementProviders/media/monitor_progress_provider.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:multi_dropdown/multiselect_dropdown.dart';
import 'package:provider/provider.dart';
import '../../models/gradeModels/grade.dart';
import '../../models/gradeModels/section.dart';
import 'common_widgets.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({Key? key}) : super(key: key);

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {

  // String? dropdownValue;

  List<String> branchID = <String>['Branch 1','Branch 2','Branch 3','Branch 4','Branch 5','Branch 6','Branch 7','Branch 8','Branch 9','Branch 0',];
  List<String> branchName = <String>['Branch 01','Branch 02','Branch 03','Branch 04','Branch 05','Branch 06','Branch 07','Branch 08','Branch 09','Branch 00',];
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
      provider.setBranches(null);
      // if (provider.branches == null || provider.branches!.isEmpty){
        provider.fetchBranches();
      // }
      // if(provider.grades == null || provider.grades!.isEmpty){
        provider.fetchGrades();
      // }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MonitorProgressProvider>();
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      body: provider.branchError != null
          ?
      Center(
        child: Text(provider.branchError!),
      )
          :
      provider.branches == null
          ?
      const Center(child: CircularProgressIndicator(),)
          :
      Column(
        children: [
          commonAppBar(provider.isPrimary ? 'Primary Progress':'Pre - Primary Progress'),
          if (provider.branches!.length > 1)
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
                            print('${element.value!} || ${element.label}');
                          }
                        },
                        options: List.generate(
                          provider.branches!.length,
                          (index) {
                            return ValueItem(
                              label: provider.branches![index].name??'NA',
                              value: provider.branches![index].id
                            );
                          })
                      ),
                    ),
                  ),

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
                  label: const Text('Switch', style: TextStyle(color: Colors.black),),
                )
              ],
            ),
          ),
          if (provider.branches!.length > 1)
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
          if (provider.branches!.length > 1)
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

          if (provider.currentBranchId != null)
            Padding(
              padding: const EdgeInsets.all(20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                    '${provider.getBranch(provider.currentBranchId!)!.name!} - ${provider.getBranch(provider.currentBranchId!)!.branchId}' ,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                    ),
                ),
              ),
            ),

          if(provider.classesForCurrentBranch.length > 1)
            CarouselSlider(
              carouselController: _classCarouselController,
              items: List.generate((provider.classesForCurrentBranch.length / 3 ).ceil(), (int i){
                return Container(
                  width: MediaQuery.of(context).size.width,
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 20),
                        child: ClassCard(
                          gradeId: provider.classesForCurrentBranch[i*3].id,
                        ),
                      ),
                      if (i*3 + 1 < provider.classesForCurrentBranch.length)
                        Padding(
                          padding: const EdgeInsets.only(right: 20),
                          child: ClassCard(
                            gradeId: provider.classesForCurrentBranch[i*3+1].id,
                          ),
                        ),
                      if (i*3 + 2 < provider.classesForCurrentBranch.length)
                        ClassCard(
                          gradeId: provider.classesForCurrentBranch[i*3+2].id,
                        ),
                    ],
                  ),
                );
              }),
              options: CarouselOptions(
                  height: 130,
                  viewportFraction: 1,
                  autoPlay: provider.classesForCurrentBranch.length > 3,
                  onPageChanged: (i, _){
                    classCarouselPage.value = i;
                  }
              ),
            ),

          if(provider.classesForCurrentBranch.isNotEmpty && provider.classesForCurrentBranch.length > 3)
            ValueListenableBuilder<int>(
              valueListenable: classCarouselPage,
              builder: (context, val, _){
                return DotsIndicator(
                  dotsCount: (provider.classesForCurrentBranch.length / 3 ).ceil(),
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

          if (provider.currentClassId != null && provider.currentClass != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Text(
                    provider.currentClass!.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.chevron_left, color: Colors.black,),
                  const Text('Lesson Plan', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),),
                  const Icon(Icons.chevron_right, color: Colors.black,),
                ],
              ),
            ),

          if(provider.isPrimary && provider.currentClassId != null)
            Container(
              height: 40,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFC7C7C7))
              ),
              child: DropdownButton<String>(
                isExpanded: true,
                value: provider.currentSubjectId,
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

          if(provider.currentClassId != null && provider.currentClass != null && provider.currentClass!.sections.isNotEmpty)
            Expanded(
              child: ListView.builder(
                itemCount: provider.currentClass!.sections.length,
                shrinkWrap: true,
                padding: const EdgeInsets.all(20),
                itemBuilder: (context, index){
                  GradeModel section = provider.getSection(provider.currentClass!.sections[index])!;
                  return GestureDetector(
                    onTap: (){
                      // print('currentSectionId: ${provider.currentSectionId} || ${provider.currentClass!.sections[index]}');
                      provider.setCurrentSectionId(provider.currentClass!.sections[index]);
                      log('branch: ${provider.currentBranchId} section: ${provider.currentSectionId}', name: 'args for progress api');
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const SubjectProgress()));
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
                          Text(
                              section.sectionName /*- ${section.subject?.name??''}"*/ ,//+ (section.subject?.name??'ljl'),
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700,),
                          ),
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