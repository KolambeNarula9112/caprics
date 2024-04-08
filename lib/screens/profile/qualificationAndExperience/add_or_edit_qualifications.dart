import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/degree_details_models.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/profileManagement/get_employee_details_service.dart';
import 'package:caprics/services/profileManagement/update_employee_details.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddOrEditQualifications extends StatefulWidget {
  final bool edit;
  final Qualification?  qualificationDetails;
   const AddOrEditQualifications({
    this.qualificationDetails,
     this.edit = false,
    super.key
  });

  @override
  State<AddOrEditQualifications> createState() => _AddOrEditQualificationsState();
}

class _AddOrEditQualificationsState extends State<AddOrEditQualifications> {
  final _qualificationFormKey = GlobalKey<FormState>();
  late TextEditingController schoolController = TextEditingController() ,
      studyController = TextEditingController(),
      startDateController = TextEditingController(),
      endDateController = TextEditingController(),
      scoreController = TextEditingController();
  String? selectedStateValue,degreeSelectedValue;

  late bool isPursuingValue = false ;

  late final DegreeDetailsModels degreeDetails;
  late Qualification  qualificationData;

  // degree
  List? selectedDegree;
  final List<List<String>> degreeList = [];


  @override
  void initState() {
    super.initState();
    if(widget.qualificationDetails == null){

      getDegreeDetails().then((value){
        degreeDetails = value;
        for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
          degreeList.add([val.code, val.sId]);
        }
        if(mounted) {
          setState(() {
          });
        }
      });
    }
    else{
      qualificationData = widget.qualificationDetails!;
      schoolController = TextEditingController(text: '${qualificationData.school}');
      studyController = TextEditingController(text: '${qualificationData.fieldOfStudy}');
      if(qualificationData.startDate != null && qualificationData.startDate != "") {
        startDateController = TextEditingController(text: DateFormat('dd-MM-yy').format(DateTime.parse('${qualificationData.startDate}')));
      }
      if(qualificationData.endDate != null && qualificationData.endDate != "") {
        endDateController = TextEditingController(text: DateFormat('dd-MM-yy').format(DateTime.parse('${qualificationData.endDate}')));
      }
      scoreController = TextEditingController(text: '${qualificationData.score}');
      if(qualificationData.isCurrent == true){
        isPursuingValue = true;
      }
      else{
        isPursuingValue = false;
      }
      getDegreeDetails().then((value){
        degreeDetails = value;
        for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
          degreeList.add([val.code, val.sId]);
        }
        for(var degree in degreeList) {
          if(degree[1] == qualificationData.degree?.id) {
            selectedDegree = degree;
            break;
          }
        }
        if(mounted) {
          setState(() {
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UpdateProvider>(
        builder: (context,value,child){
          return Scaffold(
              backgroundColor: Colors.white,
              appBar: getBackButtonAppBar(context, widget.qualificationDetails != null ? 'Edit Qualification' : 'Add Qualification',),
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
                                    decoration: containerBorder(),
                                    child: TextFormField(
                                      controller: schoolController,
                                      cursorColor: Colors.black,
                                      style: setTextStyle(14, FontWeight.w500),
                                      decoration: editInputDecoration,
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'Please enter School/University';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  textFieldTitle(title:'School/University')
                                ],
                              ),
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                    decoration: containerBorder(),
                                    child: Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: DropdownButton2(
                                        underline: Container(),
                                        isExpanded: true,
                                        items: degreeList.map(( item) =>
                                            DropdownMenuItem(
                                              value: item,
                                              child: Text(
                                                item[0], style: setTextStyle(14, FontWeight.w500),
                                              ),
                                            ))
                                            .toList(),
                                        hint: const Text('----'),
                                        value: selectedDegree,
                                        onChanged: (value) {
                                          setState(() {
                                            selectedDegree = value as List<String>;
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
                                    decoration: containerBorder(),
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
                                  decoration: containerBorder(),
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
                                       DateFormat('dd-MM-yy').format(pickedDate);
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
                            !isPursuingValue?
                            Padding(
                              padding: const EdgeInsets.only(top: 25,bottom: 10),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: containerBorder(),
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
                                            lastDate: DateTime(2030));

                                        if (pickedDate != null) {
                                          String formattedDate =
                                          DateFormat('dd-MM-yy').format(pickedDate);
                                          setState(() {
                                            endDateController.text = formattedDate; //set output date to TextField value.
                                          });
                                        } else {
                                          debugPrint("Date is not selected");
                                        }
                                      },
                                    ),
                                  ),
                                  textFieldTitle(title:'End Date')
                                ],
                              ),
                            ):
                            SizedBox.shrink(),
                            Row(
                              children: <Widget>[
                                Checkbox(
                                  visualDensity: const VisualDensity(horizontal: -4,vertical: -4),
                                  value: isPursuingValue,
                                  checkColor: Colors.black,
                                  activeColor: Colors.grey,
                                  side: const BorderSide(color: Colors.grey),
                                  onChanged: (bool? value) {
                                    setState(() {
                                      isPursuingValue = value!;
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
                                    decoration: containerBorder(),
                                    child: TextFormField(
                                      controller: scoreController,
                                      keyboardType: TextInputType.number,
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
        });

  }
  addFunction() {
    if(_qualificationFormKey.currentState!.validate()){
      var jsonUserEditData = {
      'school': schoolController.text,
      'degree': selectedDegree?[1],
      'fieldOfStudy': studyController.text,
      'startDate': startDateController.text,
      'endDate': endDateController.text,
      'score': scoreController.text,
      'isCurrent': isPursuingValue,
      'tabName': 'qualification',
      };
      if(widget.edit){
        jsonUserEditData.addAll({
          'editId': qualificationData.id
        });
      }
      updateEmployeeDetails(
          context,
          Constants.userIdValue,
          jsonUserEditData,
          path: APIPath.updateQualifications
      ).then((val) {
        Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
        showSnackbar(context, 'data has been Update.');
        Navigator.pop(context);
      });
    }
  }
}
