import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/digitalLibraryModels/preparatory_note_model.dart';
import 'package:caprics/models/gradeModels/grade.dart';
import 'package:caprics/models/subjectModels/master_subject_model.dart';
import 'package:caprics/services/digitalLibrary/get_preparatory_notes.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_grades.dart';
import 'package:caprics/services/nurtureLab/myCourses/get_subjects.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class PreparatoryNotes extends StatefulWidget {
  final String id;
  const PreparatoryNotes({
    super.key,
    required this.id
  });

  @override
  State<PreparatoryNotes> createState() => _PreparatoryNotesState();
}

class _PreparatoryNotesState extends State<PreparatoryNotes> {

  List notesList = [
    {
      'titleImage': 'assets/images/media1.png',
    },
    {
      'titleImage': 'assets/images/media2.png',
    },
    {
      'titleImage': 'assets/images/media1.png',
    },
    {
      'titleImage': 'assets/images/media1.png',
    },
  ];

  late Future<PreparatoryNotesModels> preparatoryNotesFuture;
  PreparatoryNotesModels? preparatoryNotes;
  List<PreparatoryNotesData>? filteredContent;

  late List<GradeModel> grades;
  bool gradesFetched =false;
  bool dataFetched = false;
  List<String>? selectedGrade;
  List<String> uniqueGradeIds = [];
  List<List<String>> gradeList = [];
  late PreparatoryNotesModels preparatoryNotesModels;

  @override
  void initState() {
    super.initState();
    preparatoryNotesFuture = getPreparatoryNotes(folderId: widget.id);
    getPreparatoryNotes(folderId: widget.id).then((value) {
      preparatoryNotesModels = value;
      dataFetched = true;
      setState(() {});
      filterCont();
    });
    getGrades().then((value) {
      grades = value;
      gradesFetched = true;
      for(var grade in grades) {
        if(!uniqueGradeIds.contains(grade.gradeId)) {
          gradeList.add([grade.gradeName, grade.gradeId]);
          uniqueGradeIds.add(grade.gradeId);
        }
      }
      if(mounted) {
        setState(() {}
        );
      }
      debugPrint('in grade@@: ${uniqueGradeIds} // $value');
    });
  }

  filterCont() {
    bool classId = false;
    filteredContent = preparatoryNotesModels.data!.where((notesItem) {
      debugPrint('### ${selectedGrade}');
      debugPrint('### ${notesItem.classCat?.id}');
      return (notesItem.classCat?.id == selectedGrade?[1] || selectedGrade == null);

    }).toList();
    setState(() {
    });
  }
  // filterCont({init = false, classId}) {
  //   //bool classId = false;
  //
  //   filteredContent.clear();
  //
  //   if (preparatoryNotes != null){
  //     for ( PreparatoryNotesData pnm in preparatoryNotes!.data!){
  //       if (pnm.classCat?.id == classId){
  //         filteredContent.add(pnm);
  //       }
  //     }
  //   }
  //
  // //  preparatoryNotesFuture = getPreparatoryNotes(folderId: widget.id);
  //
  // //  filteredContent = [];
  //
  //   setState(() {});
  //
  // }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: getBackButtonAppBar(context, 'Preparatory Notes', back: true, search: true, searchFunction: searchFunction),
      body: SafeArea(
        child: dataFetched?
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            child: Column(
              children: [
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: selectedGrade,
                  buttonStyleData: ButtonStyleData(
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: appColorYellow,
                            width: 1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.only(right: 10, top: 5, bottom: 5)
                  ),
                  iconStyleData: const IconStyleData(
                      icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  dropdownStyleData: DropdownStyleData(
                      maxHeight: 200,
                      scrollbarTheme: ScrollbarThemeData(
                          thumbColor: MaterialStateProperty.all<Color>(appColorYellow)
                      )
                  ),
                  menuItemStyleData: const MenuItemStyleData(
                      height: 40
                  ),
                  hint: Text(
                    '-- select --',
                    style: setTextStyle(12.0, FontWeight.w700, Colors.grey),
                  ),
                  items: gradeList.map((grade) {
                    return DropdownMenuItem(
                        value: grade,
                        child: Text(
                          grade[0],
                          style: setTextStyle(14.0, FontWeight.w400),
                        ));
                  }).toList(),
                  onChanged: (changedGrade) {
                    setState(() {
                      selectedGrade = changedGrade as List<String>;
                    //  print('idd@@${ selectedGrade?[1]}');

                    });
                    filterCont();
                  },
                ),
                // DropdownButton2(
                //   isExpanded: true,
                //   underline: Container(),
                //   value: classSelected,
                //   buttonStyleData: ButtonStyleData(
                //       decoration: BoxDecoration(
                //         border: Border.all(color: appColorYellow, width: 1),
                //         borderRadius: BorderRadius.circular(10),
                //       ),
                //       padding: const EdgeInsets.only(right: 10, top: 5, bottom: 5)
                //   ),
                //   iconStyleData: const IconStyleData(icon: Icon(Icons.keyboard_arrow_down_rounded)),
                //   dropdownStyleData: DropdownStyleData(
                //       maxHeight: 200,
                //       scrollbarTheme: ScrollbarThemeData(thumbColor: MaterialStateProperty.all<Color>(appColorYellow)
                //       )
                //   ),
                //   menuItemStyleData: const MenuItemStyleData(height: 40),
                //   hint: Text('-- select --', style: setTextStyle(12.0, FontWeight.w700, Colors.grey),),
                //   items: selectedClass.map((subject) {
                //     return DropdownMenuItem(
                //         value: subject,
                //         child: Text(subject,
                //           style: setTextStyle(14.0, FontWeight.w400),
                //         ));
                //   }).toList(),
                //   onChanged: (changedSubject) {
                //     setState(() {
                //       classSelected = changedSubject;
                //     });
                //   },
                // ),
                const SizedBox(height: 10,),
                FutureBuilder<PreparatoryNotesModels>(
                    future: preparatoryNotesFuture,
                    builder: (context,snapshot){
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Container(
                          height: 200,
                          child: Center(
                            child: CircularProgressIndicator(color: appColorYellow,),),
                        );
                      }
                      else if (snapshot.hasError) {
                        return Center(
                          child: Text(
                            "Something Went Wrong ${snapshot.error.toString()}",
                            style: setTextStyle(15, FontWeight.w600),
                          ),
                        );
                      }
                      else if (!snapshot.hasData) {
                        return Container(
                          width: 100,
                          height: 100,
                          color: Colors.red,
                        ); // Replace with an appropriate loading state
                      }
                      else if(snapshot.hasData){
                       // preparatoryNotes = snapshot.data;
                        final notesDetails = snapshot.data;
                        return Column(
                          children: [
                            if(notesDetails!.data!.isNotEmpty)
                              Padding(
                                padding:const EdgeInsets.symmetric(vertical: 10),
                                child: GridView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: 10,
                                        mainAxisSpacing: 5,
                                        childAspectRatio: 0.8
                                    ),
                                    itemCount: filteredContent?.length,
                                    itemBuilder: (context, index) {
                                      final gradeItem = filteredContent?[index];
                                      return Card(
                                        surfaceTintColor: Colors.white,
                                        color: Colors.white,
                                        elevation: 4,
                                        child: Column(
                                          children: [
                                            Flexible(
                                              child: Stack(
                                                fit: StackFit.expand,
                                                children: [
                                                  Padding(
                                                    padding: const EdgeInsets.all(5.0),
                                                    child: ClipRRect(
                                                        borderRadius: BorderRadius.circular(8),
                                                        child: Image.network(
                                                          Constants.capricsUploadsAPI + ('${gradeItem?.image}'),
                                                          fit: BoxFit.cover,
                                                        ),
                                                   //     Image.network('${gradeItem?.image}',fit: BoxFit.cover)
                                                      //  Image.asset(gradeItem['titleImage'],fit: BoxFit.cover,)
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                              ),

                            if (notesDetails.data!.isEmpty)
                              Container(
                                height: 100,
                                child: Center(
                                    child: Text('Notes List is Empty',
                                      style: setTextStyle(15, FontWeight.w600),
                                    )),
                              ),
                          ],
                        );
                      }
                      else{
                        return Container();
                      }
                    }),

              ],
            ),
          ),
        ):
        Center(child: getCircularProgressIndicator()),
      ),
    );
  }
  searchFunction(){

  }
}

