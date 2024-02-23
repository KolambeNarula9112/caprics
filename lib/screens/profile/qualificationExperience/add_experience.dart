import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/models/profileManagementsModels/employee_types_models.dart';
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

class AddExperience extends StatefulWidget {
  final bool edit;
  Experience?  experienceDetails;
  AddExperience({
    this.experienceDetails,
    this.edit = false,
    super.key
  });

  @override
  State<AddExperience> createState() => _AddExperienceState();
}

class _AddExperienceState extends State<AddExperience> {

  final _experienceFormKey = GlobalKey<FormState>();
  final List<String> titleItems = [
    'Stick pool Club',
    'Hcl',
    'Samsung',
  ];
  final List<String> employmentTypetems = [
    'Bsc',
    'CSE',
  ];
  late TextEditingController titleController,empNameController,startDateController,endDateController,locationsController;
  String? selectedStateValue,degreeSelectedValue;

  late final EmployeeTypeModels employeeTypeDetails;
  late Experience  experienceData;

  // degree
  List? selectedEmployeeType;
  final List<List<String>> employeeTypeList = [];

  @override
  void initState() {
    super.initState();

    if(widget.experienceDetails == null){
      titleController = TextEditingController();
      empNameController = TextEditingController();
      startDateController = TextEditingController();
      endDateController = TextEditingController();
      locationsController = TextEditingController();

      getEmployeeTypeDetails().then((value){
        employeeTypeDetails = value;
        for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
          employeeTypeList.add([val.code, val.sId]);
        }
        if(mounted) {
          setState(() {
          });
        }
      });
    }
    else{
      experienceData = widget.experienceDetails!;
      titleController = TextEditingController(text: '${experienceData.title}');
      empNameController = TextEditingController(text: '${experienceData.employerName}');
      startDateController = TextEditingController(text:DateFormat('yyyy-MM-dd').format(DateTime.parse('${experienceData.startDate}')));
      endDateController = TextEditingController(text: DateFormat('yyyy-MM-dd').format(DateTime.parse('${experienceData.endDate}')));
      locationsController = TextEditingController(text: '${experienceData.location}');
      getEmployeeTypeDetails().then((value){
        employeeTypeDetails = value;
        for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
          employeeTypeList.add([val.code, val.sId]);
        }
        for(var degree in employeeTypeList) {
          if(degree[1] == experienceData.employmentType) {
            selectedEmployeeType = degree;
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
              appBar: getBackButtonAppBar(context, widget.experienceDetails != null ? 'Edit Experience' : 'Add Experience',),
              body: SafeArea(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Form(
                        key: _experienceFormKey,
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
                                      controller: titleController,
                                      cursorColor: Colors.black,
                                      style: setTextStyle(14, FontWeight.w500),
                                      decoration: editInputDecoration,
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'Please enter Title';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  textFieldTitle(title:'Title')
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
                                        items: employeeTypeList.map(( item) =>
                                            DropdownMenuItem(
                                              value: item,
                                              child: Text(
                                                item[0], style: setTextStyle(14, FontWeight.w500),
                                              ),
                                            ))
                                            .toList(),
                                        hint: const Text('----'),
                                        value: selectedEmployeeType,
                                        onChanged: (value) {
                                          setState(() {
                                            selectedEmployeeType = value as List<String>;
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
                                textFieldTitle(title:'Employment Type')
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
                                      controller: empNameController,
                                      cursorColor: Colors.black,
                                      style: setTextStyle(14, FontWeight.w500),
                                      decoration: editInputDecoration,
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'Please enter Employer Name';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  textFieldTitle(title:'Employer Name')
                                ],
                              ),
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  decoration: containerBorder(),
                                  child: TextFormField(
                                    controller: locationsController,
                                    cursorColor: Colors.black,
                                    style: setTextStyle(14, FontWeight.w500),
                                    decoration: editInputDecoration,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please enter Location';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                textFieldTitle(title:'Location')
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
                            ),
                            Stack(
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
    if(_experienceFormKey.currentState!.validate()){
      var jsonUserEditData = {
        'title': titleController.text,
        'employmentType': selectedEmployeeType?[1],
        'employerName': empNameController.text,
        'location': locationsController.text,
        'startDate': startDateController.text,
        'endDate': endDateController.text,
        'tabName': 'experience',
      };
      if(widget.edit){
        jsonUserEditData.addAll({
          'editId': experienceData.id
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
