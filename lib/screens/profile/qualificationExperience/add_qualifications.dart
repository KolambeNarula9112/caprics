import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AddQualifications extends StatefulWidget {
  const AddQualifications({super.key});

  @override
  State<AddQualifications> createState() => _AddQualificationsState();
}

class _AddQualificationsState extends State<AddQualifications> {
  final _qualificationFormKey = GlobalKey<FormState>();
  final List<String> universityItems = [
    'Delhi University',
    'MDU University',
  ];
  final List<String> degreeItems = [
    'Bsc',
    'CSE',
  ];
  late TextEditingController studyController,startDateController,endDateController,scoreController;
  String? selectedStateValue,degreeSelectedValue;
  bool value = false;

  @override
  void initState() {
    super.initState();
    studyController = TextEditingController();
    startDateController = TextEditingController();
    endDateController = TextEditingController();
    scoreController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Add Qualification',),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Form(
                key: _qualificationFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10,bottom: 25),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                              decoration: containerBoader(),
                              child: Padding(
                                padding: const EdgeInsets.all(5),
                                child: DropdownButton2<String>(
                                  underline: Container(),
                                  isExpanded: true,
                                  items: universityItems.map((String item) =>
                                      DropdownMenuItem<String>(
                                        value: item,
                                        child: Text(
                                          item, style: setTextStyle(14, FontWeight.w500),
                                          // overflow: TextOverflow.ellipsis,
                                        ),
                                      ))
                                      .toList(),
                                  value: selectedStateValue,
                                  onChanged: (String? value) {
                                    setState(() {
                                      selectedStateValue = value;
                                    });
                                  },
                                  buttonStyleData: const ButtonStyleData(
                                    padding: EdgeInsets.only(left: 0, right: 0),
                                    elevation: 2,
                                  ),
                                  iconStyleData: const IconStyleData(
                                    icon: Icon(Icons.keyboard_arrow_down,),
                                    iconSize: 25,
                                    iconEnabledColor: Colors.black,
                                    iconDisabledColor: Colors.grey,
                                  ),
                                  dropdownStyleData: DropdownStyleData(
                                    padding: const EdgeInsets.only(left: 0, right: 0,),
                                    maxHeight: 200,
                                    decoration: const BoxDecoration(color: Colors.grey,),
                                    scrollbarTheme: ScrollbarThemeData(
                                      radius: const Radius.circular(40),
                                      thickness: MaterialStateProperty.all<double>(6),
                                      thumbVisibility: MaterialStateProperty.all<bool>(true),
                                    ),
                                  ),
                                  menuItemStyleData:
                                  const MenuItemStyleData(height: 40, padding: EdgeInsets.only(left: 14, right: 14),
                                  ),
                                ),
                              )
                          ),
                          textFieldTitle(title:'School/University')
                        ],
                      ),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                            decoration: containerBoader(),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: DropdownButton2<String>(
                                underline: Container(),
                                isExpanded: true,
                                items: degreeItems.map((String item) =>
                                    DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(
                                        item, style: setTextStyle(14, FontWeight.w500),
                                        // overflow: TextOverflow.ellipsis,
                                      ),
                                    ))
                                    .toList(),
                                value: degreeSelectedValue,
                                onChanged: (String? value) {
                                  setState(() {
                                    degreeSelectedValue = value;
                                  });
                                },
                                buttonStyleData: const ButtonStyleData(
                                  padding: EdgeInsets.only(left: 0, right: 0),
                                  elevation: 2,
                                ),
                                iconStyleData: const IconStyleData(
                                  icon: Icon(Icons.keyboard_arrow_down,),
                                  iconSize: 25,
                                  iconEnabledColor: Colors.black,
                                  iconDisabledColor: Colors.grey,
                                ),
                                dropdownStyleData: DropdownStyleData(
                                  padding: const EdgeInsets.only(left: 0, right: 0,),
                                  maxHeight: 200,
                                  decoration: const BoxDecoration(color: Colors.grey,),
                                  scrollbarTheme: ScrollbarThemeData(
                                    radius: const Radius.circular(40),
                                    thickness: MaterialStateProperty.all<double>(6),
                                    thumbVisibility: MaterialStateProperty.all<bool>(true),
                                  ),
                                ),
                                menuItemStyleData:
                                const MenuItemStyleData(height: 40, padding: EdgeInsets.only(left: 14, right: 14),
                                ),
                              ),
                            )
                        ),
                        textFieldTitle(title:'Degree')
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 25),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            decoration: containerBoader(),
                            child: TextFormField(
                              controller: studyController,
                              cursorColor: Colors.black,
                              style: setTextStyle(14, FontWeight.w500),
                              decoration: editInputDecoration,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please enter Field of study';
                                }
                                return null;
                              },
                            ),
                          ),
                          textFieldTitle(title:'Field of study')
                        ],
                      ),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          decoration: containerBoader(),
                          child: TextFormField(
                            controller: startDateController,
                            style: TextStyle(color: appColorBlack,),
                            decoration:
                            withIconInputDecoration(
                              const ImageIcon(
                                AssetImage("assets/profileIcons/calender.png"),
                                color: Colors.grey,
                              ),),
                            readOnly: true,
                            onTap: () async {
                              DateTime? pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(1900),
                                  lastDate: DateTime.now());

                              if (pickedDate != null) {
                                String formattedDate =
                                DateFormat('dd-MMM-yyyy').format(pickedDate);
                                setState(() {
                                  startDateController.text = formattedDate; //set output date to TextField value.
                                });
                              } else {
                                print("Date is not selected");
                              }
                            },
                          ),
                        ),
                        textFieldTitle(title:'Start Date')
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 25,bottom: 10),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            decoration: containerBoader(),
                            child: TextFormField(
                              controller: endDateController,
                              style: TextStyle(color: appColorBlack,),
                              decoration:
                              withIconInputDecoration(
                                const ImageIcon(
                                  AssetImage("assets/profileIcons/calender.png"),
                                  color: Colors.grey,
                                ),),
                              readOnly: true,
                              onTap: () async {
                                DateTime? pickedDate = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(1900),
                                    lastDate: DateTime.now());

                                if (pickedDate != null) {
                                  String formattedDate =
                                  DateFormat('dd-MMM-yyyy').format(pickedDate);
                                  setState(() {
                                    endDateController.text = formattedDate; //set output date to TextField value.
                                  });
                                } else {
                                  print("Date is not selected");
                                }
                              },
                            ),
                          ),
                          textFieldTitle(title:'End Date')
                        ],
                      ),
                    ),
                    Row(
                      children: <Widget>[
                        Checkbox(
                          visualDensity: const VisualDensity(horizontal: -4,vertical: -4),
                          value: value,
                          checkColor: Colors.black,
                          activeColor: Colors.grey,
                          side: const BorderSide(color: Colors.grey),
                          onChanged: (bool? value) {
                            setState(() {
                              this.value = value!;
                            });
                          },
                        ),
                        Text('Currently Pursuing', style: setTextStyle(13, FontWeight.w500)), //Text
                      ], //<Widget>[]
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 25),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            decoration: containerBoader(),
                            child: TextFormField(
                              controller: scoreController,
                              cursorColor: Colors.black,
                              style: setTextStyle(14, FontWeight.w500),
                              decoration: editInputDecoration,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please enter Score';
                                }
                                return null;
                              },
                            ),
                          ),
                          textFieldTitle(title:'Score')
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                      child: yellowRoundedButton(addFunction, 'Add'),
                    ),
                  ],
                ),
              ),
            ),
          )
      )
      );
  }
  addFunction() {

  }
}
