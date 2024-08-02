import 'package:caprics/main.dart';
import 'package:caprics/stateManagementProviders/media/monitor_progress_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../models/gradeModels/grade.dart';
import '../../widgets/containerStyleBorder/containerDecorations.dart';

Container commonAppBar(String appBarTitleText){
  return Container(
    height: 90,
    // width: MediaQuery.of(context).size.width,
    decoration: const BoxDecoration(
      image: DecorationImage(
          image: AssetImage(
            'assets/images/appbgimg.png',
          ),
          fit: BoxFit.fill
      ),
    ),
    alignment: Alignment.bottomLeft,
    child: Row(
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.black,),
          onPressed: (){
            Navigator.pop(navKey.currentState!.context);
          },
        ),
        Text(
            appBarTitleText,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            )
        )
      ],
    ),
  );
}

Widget branchCard({
  required String branchId,
  required String branchName,
  required double progress,
  required bool isSelected,
  required Color color,
}){
  return StatefulBuilder(
    builder: (context, setBranchCardState) {
      return GestureDetector(
        onTap: (){
          setBranchCardState((){
            isSelected = !isSelected;
          });
        },
        child: Container(
          height: 120,
          width: 90,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
            boxShadow: const [
              BoxShadow(
                  offset: Offset(0,3),
                  blurRadius: 6,
                  color: Color(0x40000029)
              ),
            ],
            border: isSelected ? Border.all(color: color) : null,
          ),
          child: Column(
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: 80,
                    width: 80,
                    child: SvgPicture.asset(
                      'assets/icons/waterInCircle.svg',
                      fit: BoxFit.fitWidth,
                      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                    ),
                  ),
                  SizedBox(
                    height: 80,
                    width: 80,
                    child: CircularProgressIndicator(
                      backgroundColor: color.withOpacity(0.3),
                      color: color, //Colors.red[700],
                      value: progress,
                      strokeWidth: 5,
                      strokeAlign: -1,
                    ),
                  ),
                  Positioned(
                    top: 20,
                    child:SizedBox(
                      width: 80,
                      height: 20,
                      child: Center(
                        child: Text(
                          '${(progress*100).toStringAsFixed(1)}%',
                          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w800),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              vGap(10),
              Text(
                branchName,
                style: const TextStyle(
                    fontSize:10,
                    fontWeight: FontWeight.w700
                ),
                maxLines: 1,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      );
    }
  );
}


class ClassCard extends StatelessWidget {
  const ClassCard({Key? key, required this.gradeId}) : super(key: key);

  final String gradeId;

  @override
  Widget build(BuildContext context) {
    Color color = Color(0xFFFF7890);
    bool isCurrentGrade = false;
    final grade = context.select<MonitorProgressProvider, GradeModel?>((pvd){
      isCurrentGrade = pvd.currentClassId == gradeId;
      if (pvd.grades == null){
        return null;
      }
      if (pvd.grades!.any((grade) => grade.gradeId == gradeId)){
        return pvd.grades!.firstWhere((grade) => grade.gradeId == gradeId );
      } else {
        return null;
      }
    });
    if (grade == null){
      return const SizedBox(
        width: 110,
        height: 100,
        child: Text('Grade Not Found')
      );
    }
    return GestureDetector(
      onTap: (){
        final provider = context.read<MonitorProgressProvider>();
        provider.setCurrentClassId(gradeId);
        provider.nl();
      },
      child: Stack(
        children: [
          Container(
            width: 110,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              boxShadow : const [
                BoxShadow(
                    offset: Offset(0,3),
                    blurRadius: 6,
                    color: Color(0x40000029)
                ),
              ],
              color: Colors.white,
            ),
          ),
          Container(
            width: 110,
            height: 100,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: isCurrentGrade
                  ?
              LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.white, color.withOpacity(0.1)]
              )
                  :
              null,
              color: isCurrentGrade ? null : Colors.white,
              border: isCurrentGrade ? Border.all(color: color) : null,
            ),
            child: Column(
              children: [
                Container(
                  height: 50,
                  width: 90,
                  padding: const EdgeInsets.all(10),
                  decoration:BoxDecoration(
                    color: isCurrentGrade ? Colors.white : color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${(0.3*100).toStringAsFixed(1)}%',
                        style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w800),
                      ),
                      LinearProgressIndicator(
                        value: 0.3,
                        color: color,
                        backgroundColor: Colors.grey[400],
                        minHeight: 10,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ],
                  ),
                ),
                vGap(10),
                Text(grade.gradeName, style: TextStyle(fontSize: 12, fontWeight: isCurrentGrade ? FontWeight.w700 : FontWeight.w300),)
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget classCard({
  required String classId,
  required String className,
  required double progress,
  required Color color,
  required bool isSelected,
  required Function onTap,
}){
  return StatefulBuilder(
    builder: (context, setClassCardState) {
      return GestureDetector(
        onTap: (){
          setClassCardState((){
            isSelected = !isSelected;
          });
          onTap();
        },
        child: Stack(
          children: [
            Container(
              width: 110,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                boxShadow : const [
                  BoxShadow(
                      offset: Offset(0,3),
                      blurRadius: 6,
                      color: Color(0x40000029)
                  ),
                ],
                color: Colors.white,
              ),
            ),
            Container(
              width: 110,
              height: 100,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: isSelected
                    ?
                LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.white, color.withOpacity(0.1)]
                )
                    :
                null,
                color: isSelected ? null : Colors.white,
                border: isSelected ? Border.all(color: color) : null,
              ),
              child: Column(
                children: [
                  Container(
                    height: 50,
                    width: 90,
                    padding: const EdgeInsets.all(10),
                    decoration:BoxDecoration(
                      color: isSelected ? Colors.white : color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '${(progress*100).toStringAsFixed(1)}%',
                          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w800),
                        ),
                        LinearProgressIndicator(
                          value: progress,
                          color: color,
                          backgroundColor: Colors.grey[400],
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ],
                    ),
                  ),
                  vGap(10),
                  Text(className, style: TextStyle(fontSize: 12, fontWeight: isSelected ? FontWeight.w700 : FontWeight.w300),)
                ],
              ),
            ),
          ],
        ),
      );
    }
  );
}

Widget progressStatusCard({
  required int type, // 1 for completed, 0 for In-Progress, -1 for Not-started
  required int count,
  bool selected = false,
}){
  return StatefulBuilder(
    builder: (context, progressStatusSetState) {
      return InkWell(
        onTap: (){
          progressStatusSetState((){selected = !selected;});
        },
        child: Container(
          height: 60,
          // width: MediaQuery.of(context).size.width/3 - 40,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: !selected
                ? Colors.white
                : type == 1 ? Colors.green[100] : type == 0 ? Colors.orange[100] : Colors.red[100],
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: type == 1 ? Colors.green : type == 0 ? Colors.orange : Colors.red,),
            boxShadow : const [
              BoxShadow(
                offset: Offset(0,3),
                blurRadius: 6,
                color: Color(0x40000029),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                  count.toString(),
                  style: TextStyle(
                      color: type == 1 ? Colors.green : type == 0 ? Colors.orange : Colors.red,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                  ),
              ),
              Text(
                type == 1 ? 'Completed': type == 0 ? 'In-Progress' : 'Not-Started',
                style: const TextStyle(fontSize: 12,),
              ),
            ],
          ),
        ),
      );
    }
  );
}