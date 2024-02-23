import 'package:caprics/colors/colors.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../models/profileManagementsModels/employee_details_models.dart';
import '../../services/profileManagement/update_employee_details.dart';
import '../../stateManagementProviders/profile/about_me_provider.dart';
import '../../utility/constants.dart';

class VolunteerPage extends StatefulWidget {
  final bool edit;
  EmployeeDetailsModels? employeeDetailsModels;
  VolunteerPage({
    this.employeeDetailsModels,
    this.edit = false,
    super.key,
  });

  @override
  State<VolunteerPage> createState() => _VolunteerPageState();
}

class _VolunteerPageState extends State<VolunteerPage> {
  late VolunteerPage volunteerExperience;
  // List volunteerList = [
  //   {
  //     'organization_name': 'Organization Name',
  //     'desc':
  //         'Lorem ipsum dolor sit amet consectetur. Maurisfringilla mattis fusce bibendum risus.'
  //   },
  //   {
  //     'organization_name': 'Organization Name',
  //     'desc':
  //         'Lorem ipsum dolor sit amet consectetur. Maurisfringilla mattis fusce bibendum risus.'
  //   },
  // ];
  final _volunteerFormKey = GlobalKey<FormState>();
  late TextEditingController organizationController,
      positionController,
      startDateController,
      endDateController,
      descriptionController;
  late EmployeeDetailsModels employeeData;
  @override
  void initState() {
    super.initState();
    organizationController = TextEditingController();
    positionController = TextEditingController();
    startDateController = TextEditingController();
    endDateController = TextEditingController();
    descriptionController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Volunteer Experience'),
      body: SafeArea(
          child:SingleChildScrollView(
            child: Consumer<UpdateProvider>(
                builder: (context,value,child){
                  if(value.employeeDetails != null) {
                    employeeData = value.employeeDetails!;
                    return  Column(
                      children: [
                        InkWell(
                          onTap: () {
                            organizationController = TextEditingController();
                            positionController = TextEditingController();
                            startDateController = TextEditingController();
                            endDateController = TextEditingController();
                            descriptionController = TextEditingController();
                            commonBottomSheet();
                          },
                          child: Align(
                              alignment: Alignment.center,
                              child: addButtonWithCenter(context: context)),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          child: (value.employeeDetails?.staff?.volunteerExperience == null || value.employeeDetails?.staff?.volunteerExperience!.length == 0)
                              ? Align(
                              alignment: Alignment.center,
                              child: Text('VolunteerExperience Data is Empty', style: setTextStyle(13, FontWeight.w400),))
                              :  ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: employeeData.staff!.volunteerExperience?.length,
                                  itemBuilder: (context, index) {
                                    final volunteerItem =
                                    employeeData.staff!.volunteerExperience?[index];
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 10),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: containerWithYellowBg(),
                                        child: Padding(
                                            padding: const EdgeInsets.only(
                                                left: 10, right: 10, top: 10, bottom: 15),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.end,
                                                  children: [
                                                    InkWell(
                                                      onTap: () {
                                                        organizationController =
                                                            TextEditingController(
                                                                text: volunteerItem
                                                                    ?.organization);
                                                        positionController =
                                                            TextEditingController(
                                                                text: volunteerItem?.role);
                                                        startDateController =
                                                            TextEditingController(
                                                                text: volunteerItem?.startDate);
                                                        endDateController =
                                                            TextEditingController(
                                                                text: volunteerItem?.endDate);
                                                        descriptionController =
                                                            TextEditingController(
                                                                text: volunteerItem?.desc);

                                                        commonBottomSheet(
                                                            edit: true,
                                                            identityId: volunteerItem);
                                                      },
                                                      child: Image.asset(
                                                        'assets/profileIcons/edit.png',
                                                        height: 12,
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      width: 10,
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        deleteIdentity(volunteerItem);
                                                      },
                                                      child: Image.asset(
                                                        'assets/profileIcons/delete.png',
                                                        color: appColorBlack,
                                                        height: 12,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Container(
                                                      height: 8,
                                                      width: 8,
                                                      decoration: BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          color: appColorYellow),
                                                    ),
                                                    const SizedBox(
                                                      width: 8,
                                                    ),
                                                    Flexible(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                        children: [
                                                          Text(
                                                            '${volunteerItem?.organization}',
                                                            //volunteerItem['organization_name'],
                                                            style: setTextStyle(
                                                                13, FontWeight.w600),
                                                          ),
                                                          Text(
                                                            '${volunteerItem?.role ?? ''}, ${DateFormat('yyyy').format(DateTime.parse(volunteerItem?.startDate ?? ''))}-${DateFormat('yyyy').format(DateTime.parse(volunteerItem?.endDate ?? ''))}',
                                                            // '${volunteerItem?.role ?? ''}, ${volunteerItem?.startDate ?? ''}-${volunteerItem?.endDate ?? ''}',
                                                            // 'Title , 2023-2024',
                                                            style: setTextStyle(
                                                                13, FontWeight.w600),
                                                          ),
                                                          Text(
                                                            '${volunteerItem?.desc}',
                                                            //volunteerItem['desc'],
                                                            style: setTextStyle(
                                                                12, FontWeight.w400),
                                                          ),
                                                        ],
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            )),
                                      ),
                                    );
                                  },
                          ),
                        ),

                      ],
                    );
                  }
                  return Center(child: CircularProgressIndicator(color: appColorYellow,),);
                }
            ),
          ),
      ),

      //     Consumer<UpdateProvider>(builder: (context, value, child) {
      //   if (value.employeeDetails != null) {
      //     employeeData = value.employeeDetails!;
      //     // print("employeeData.staff");
      //     // print(employeeData.staff!.publication);
      //   }
      //   //if(value.employeeDetails != null)
      //   return SingleChildScrollView(
      //     child: Padding(
      //       padding: const EdgeInsets.symmetric(horizontal: 20),
      //       child:
      //     ),
      //   );
      // })),
    );
  }

  deleteIdentity(volunteerItem) {
    if (volunteerItem != null) {
      print('Deleting item with ID: ${volunteerItem.id}');
      var jsonUserEditData = {
        'tabName': 'volunteerExperience',
        'delId': volunteerItem.id,
      };
      updateEmployeeDetails(context, Constants.userIdValue, jsonUserEditData,
              path: APIPath.updateQualifications)
          .then((val) {
        Provider.of<UpdateProvider>(context, listen: false)
            .updateAbout(context);
        showSnackbar(context, 'data has been deleted.');
        // Navigator.pop(context);
      });
    } else {
      print('Error: Publisher item is null');
    }
  }

  commonBottomSheet({edit = false, identityId}) {
    editAbout() {
      if (_volunteerFormKey.currentState!.validate()) {
        var jsonUserEditData = {
          'organization': organizationController.text,
          'role': positionController.text, // Access text value
          'startDate': startDateController.text,
          'endDate': endDateController.text,
          'desc': descriptionController.text,

          'tabName': 'volunteerExperience',
          'editId': identityId.id
        };
        updateEmployeeDetails(context, Constants.userIdValue, jsonUserEditData,
                path: APIPath.updateQualifications)
            .then((val) {
          Provider.of<UpdateProvider>(context, listen: false)
              .updateAbout(context);
          showSnackbar(context, 'data has been Update.');
          Navigator.pop(context);
        });
      }
    }

    return showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: Colors.white,
        context: context,
        builder: (context) => StatefulBuilder(builder: (context, setState) {
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: -45,
                    right: 15,
                    child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Icon(
                          Icons.close,
                          size: 35,
                          color: Colors.white,
                        )),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Form(
                        key: _volunteerFormKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(
                              height: 20,
                            ),
                            Text("Add Volunteer Experience",
                                style: setTextStyle(20, FontWeight.w600)),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 25),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: containerBorder(),
                                    child: TextFormField(
                                      controller: organizationController,
                                      cursorColor: Colors.black,
                                      style: setTextStyle(14, FontWeight.w500),
                                      decoration: editInputDecoration,
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'Please enter Organization';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  textFieldTitle(title: 'Organization')
                                ],
                              ),
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  decoration: containerBorder(),
                                  child: TextFormField(
                                    controller: positionController,
                                    cursorColor: Colors.black,
                                    style: setTextStyle(14, FontWeight.w500),
                                    decoration: editInputDecoration,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please enter Position/Role';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                textFieldTitle(title: 'Position/Role')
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
                                      style: TextStyle(
                                        color: appColorBlack,
                                      ),
                                      decoration: withIconInputDecoration(
                                        const ImageIcon(
                                          AssetImage(
                                              "assets/profileIcons/calender.png"),
                                          color: Colors.grey,
                                        ),
                                      ),
                                      readOnly: true,
                                      onTap: () async {
                                        DateTime? pickedDate =
                                            await showDatePicker(
                                                context: context,
                                                initialDate: DateTime.now(),
                                                firstDate: DateTime(1900),
                                                lastDate: DateTime.now());

                                        if (pickedDate != null) {
                                          String formattedDate =
                                              DateFormat('dd-MMM-yyyy')
                                                  .format(pickedDate);
                                          setState(() {
                                            startDateController.text =
                                                formattedDate; //set output date to TextField value.
                                          });
                                        } else {
                                          print("Date is not selected");
                                        }
                                      },
                                    ),
                                  ),
                                  textFieldTitle(title: 'Start Date')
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
                                    style: TextStyle(
                                      color: appColorBlack,
                                    ),
                                    decoration: withIconInputDecoration(
                                      const ImageIcon(
                                        AssetImage(
                                            "assets/profileIcons/calender.png"),
                                        color: Colors.grey,
                                      ),
                                    ),
                                    readOnly: true,
                                    onTap: () async {
                                      DateTime? pickedDate =
                                          await showDatePicker(
                                              context: context,
                                              initialDate: DateTime.now(),
                                              firstDate: DateTime(1900),
                                              lastDate: DateTime.now());

                                      if (pickedDate != null) {
                                        String formattedDate =
                                            DateFormat('dd-MMM-yyyy')
                                                .format(pickedDate);
                                        setState(() {
                                          endDateController.text =
                                              formattedDate; //set output date to TextField value.
                                        });
                                      } else {
                                        print("Date is not selected");
                                      }
                                    },
                                  ),
                                ),
                                textFieldTitle(title: 'End Date')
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
                                      controller: descriptionController,
                                      cursorColor: Colors.black,
                                      style: setTextStyle(14, FontWeight.w500),
                                      decoration: editInputDecoration,
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'Please enter Description';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  textFieldTitle(title: 'Description')
                                ],
                              ),
                            ),
                            Align(
                              alignment: Alignment.center,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 30, vertical: 20),
                                child: yellowRoundedButton(
                                    edit == false ? saveFunction : editAbout,
                                    'Save'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }));
  }

  saveFunction() {
    if (_volunteerFormKey.currentState!.validate()) {
      var jsonUserEditData = {
        'organization': organizationController.text,
        'role': positionController.text, // Access text value
        'startDate': startDateController.text,
        'endDate': endDateController.text,
        'desc': descriptionController.text,

        'tabName': 'volunteerExperience',
      };
      updateEmployeeDetails(context, Constants.userIdValue, jsonUserEditData,
              path: APIPath.updateQualifications)
          .then((val) {
        Provider.of<UpdateProvider>(context, listen: false)
            .updateAbout(context);
        showSnackbar(context, 'data has been Update.');
        Navigator.pop(context);
      });
    }
  }
}
