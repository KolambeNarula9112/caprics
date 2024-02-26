import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class PreparatoryNotes extends StatefulWidget {
  const PreparatoryNotes({super.key});

  @override
  State<PreparatoryNotes> createState() => _PreparatoryNotesState();
}

class _PreparatoryNotesState extends State<PreparatoryNotes> {

  final List<String> selectedClass = ['class1', 'class2',];
  String? classSelected;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: getBackButtonAppBar(context, 'Preparatory Notes', back: true, search: true, searchFunction: searchFunction),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            child: Column(
              children: [
                DropdownButton2(
                  isExpanded: true,
                  underline: Container(),
                  value: classSelected,
                  buttonStyleData: ButtonStyleData(
                      decoration: BoxDecoration(
                        border: Border.all(color: appColorYellow, width: 1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.only(right: 10, top: 5, bottom: 5)
                  ),
                  iconStyleData: const IconStyleData(icon: Icon(Icons.keyboard_arrow_down_rounded)),
                  dropdownStyleData: DropdownStyleData(
                      maxHeight: 200,
                      scrollbarTheme: ScrollbarThemeData(thumbColor: MaterialStateProperty.all<Color>(appColorYellow)
                      )
                  ),
                  menuItemStyleData: const MenuItemStyleData(height: 40),
                  hint: Text('-- select --', style: setTextStyle(12.0, FontWeight.w700, Colors.grey),),
                  items: selectedClass.map((subject) {
                    return DropdownMenuItem(
                        value: subject,
                        child: Text(subject,
                          style: setTextStyle(14.0, FontWeight.w400),
                        ));
                  }).toList(),
                  onChanged: (changedSubject) {
                    setState(() {
                      classSelected = changedSubject;
                    });
                  },
                ),
                const SizedBox(height: 10,),
                GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 5,
                        childAspectRatio: 0.8
                    ),
                    itemCount: notesList.length,
                    itemBuilder: (context, index) {
                      final gradeItem = notesList[index];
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
                                        child: Image.asset(gradeItem['titleImage'],fit: BoxFit.cover,)
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
  searchFunction(){

  }
}

