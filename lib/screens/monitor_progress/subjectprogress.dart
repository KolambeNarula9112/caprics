import 'package:caprics/screens/monitor_progress/chapter_progress.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../stateManagementProviders/media/monitor_progress_provider.dart';
import 'common_widgets.dart';

class SubjectProgress extends StatefulWidget {
  const SubjectProgress({Key? key}) : super(key: key);

  @override
  State<SubjectProgress> createState() => _SubjectProgressState();
}

class _SubjectProgressState extends State<SubjectProgress> {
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

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider = context.read<MonitorProgressProvider>();
      if (provider.currentBranchId == null){
        provider.setCourseProgressError('Branch ID not found... !');
      } else if (provider.currentSectionId == null){
        provider.setCourseProgressError('Section ID not found... !');
      } else{
        if(provider.isPrimary){
          provider.fetchPrimaryCourseProgress(provider.currentBranchId!, provider.currentSectionId!);
        } else{
          provider.fetchPrePrimaryCourseProgress(provider.currentBranchId!, provider.currentSectionId!);
          provider.nl();
        }
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MonitorProgressProvider>();
    return Scaffold(
        backgroundColor: const Color(0xFFFBFBFB),
        body:

        provider.courseProgressError != null
            ?
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
              child: Text(provider.courseProgressError!),
            )
            :
        provider.courseProgress == null
            ?
            const Center(child: CircularProgressIndicator(),)
            :
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            commonAppBar(provider.isPrimary ? 'Primary Progress' :'Pre - Primary Progress'),
            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow : const [
                  BoxShadow(
                      offset: Offset(0,3),
                      blurRadius: 6,
                      color: Color(0x40000029),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Class Section - Subject',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                        vGap(10),
                        const Text(
                          'Lesson Plan',
                          style: TextStyle(fontSize: 12,),
                        ),
                        vGap(10),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: LinearProgressIndicator(
                                value: 0.8,
                                color: Colors.red,
                                backgroundColor: Colors.grey[400],
                                minHeight: 20,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            hGap(10),
                            Text('80.0%', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),)
                          ],
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      progressStatusCard(type: 1, count: 4),
                      hGap(20),
                      progressStatusCard(type: 0, count: 4),
                      hGap(20),
                      progressStatusCard(type: -1, count: 4),
                    ],
                  ),
                ],
              ),
            ),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                padding: const EdgeInsets.all(20),
                itemCount: provider.courseProgress!.length,
                itemBuilder: (context, index){
                  return GestureDetector(
                    onTap: (){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => ChapterProgress()));
                    },
                    child: Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        Container(
                          height: 80,
                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFFFF),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.green),
                            boxShadow : const [
                              BoxShadow(
                                offset: Offset(0,3),
                                blurRadius: 6,
                                color: Color(0x40000029),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: 50,
                                width: 60,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFFFFF),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const FlutterLogo(size: 20,),
                              ),
                              hGap(15),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(provider.courseProgress![index].name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),),
                                  Text(
                                     '${provider.courseProgress![index].language}, ${provider.courseProgress![index].level}',
                                    style: const TextStyle(fontSize: 12),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Text(
                                getProgress(provider.courseProgress![index].completedSubtopics, provider.courseProgress![index].totalSubtopics),
                                // '${provider.courseProgress![index].completedSubtopics} / ${provider.courseProgress![index].totalSubtopics}',
                                // '${(provider.courseProgress![index].completedSubtopics / provider.courseProgress![index].totalSubtopics).toStringAsFixed(1)}%',
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                        Positioned.fill(
                          child: LinearProgressIndicator(
                            value: double.tryParse(getProgress(provider.courseProgress![index].completedSubtopics, provider.courseProgress![index].totalSubtopics)),//branchProgress[index],
                            backgroundColor: Colors.white.withOpacity(0.1),
                            color: const Color(0x4088FFBB),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(10),
                              topLeft: Radius.circular(10),
                            ),
                            minHeight: 80,
                          ),
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return vGap(15);
                },
              ),
            ),
            
          ],
        ),
    );
  }

  String getProgress(int m, int n,){
    if ( n == 0){
      return '0';
    }
    return (m/n).toStringAsFixed(1);
  }
}