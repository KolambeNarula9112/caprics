import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/profileManagement/update_employee_details.dart';
import 'package:caprics/stateManagementProviders/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class MyPublication extends StatefulWidget {
  final bool edit;
  Qualification? qualificationDetails;
  MyPublication({
    this.qualificationDetails,
    this.edit = false,
    super.key,
    EmployeeDetailsModels? employeeDetailsModels,
  });

  @override
  State<MyPublication> createState() => _MyPublicationState();
}

class _MyPublicationState extends State<MyPublication> {
  late Qualification qualificationData;
  List publicationsList = [
    {
      'organization_name': 'Organization Name',
      'desc': 'Lorem ipsum dolor sit amet consectetur. Orci molestie gravida sit quam velit gravida facilisi placerat mi.'
          ' Lobortis enim diam purus dui faucibus orci a tristique laoreet. Sapien sit et eget in diam in malesuada pellentesque.'
          ' Praesent faucibus lectus.'
    },
    {
      'organization_name': 'Organization Name',
      'desc': 'Lorem ipsum dolor sit amet consectetur. Orci molestie gravida sit quam velit gravida facilisi placerat mi.'
          ' Lobortis enim diam purus dui faucibus orci a tristique laoreet. Sapien sit et eget in diam in malesuada pellentesque.'
          ' Praesent faucibus lectus.'
    },
  ];
  final _volunteerFormKey = GlobalKey<FormState>();
  late TextEditingController titleController,
      publisherController,
      publishDateController,
      authorController,
      descriptionController;

  late EmployeeDetailsModels employeeData;

  @override
  void initState() {
    super.initState();
    if (widget.qualificationDetails == null) {
      titleController = TextEditingController();
      publisherController = TextEditingController();
      publishDateController = TextEditingController();
      authorController = TextEditingController();
      descriptionController = TextEditingController();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'My Publication'),
      body: SafeArea(
          child: Consumer<UpdateProvider>(builder: (context, value, child) {
            if(value.employeeDetails != null){
        employeeData = value.employeeDetails!;
        print("employeeData.staff");
        print(employeeData.staff!.publication);
            }
        //if(value.employeeDetails != null)
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                InkWell(
                  onTap: () {
                    titleController = TextEditingController();
                    publisherController = TextEditingController();
                    publishDateController = TextEditingController();
                    authorController = TextEditingController();
                    descriptionController = TextEditingController();
                    commonBottomSheet();
                  },
                  child: Align(
                      alignment: Alignment.center,
                      child: addButtonWithCenter(context: context)),
                ),
                const SizedBox(
                  height: 20,
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: publicationsList.length,
                  itemBuilder: (context, index) {
                    final volunteerItem = publicationsList[index];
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
                                    Image.asset(
                                      'assets/profileIcons/edit.png',
                                      height: 12,
                                      width: 12,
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
                                        width: 12,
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
                                            'Title',
                                            style: setTextStyle(
                                                13, FontWeight.w600),
                                          ),
                                          Text(
                                            'Publisher',
                                            style: setTextStyle(
                                                13, FontWeight.w400),
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                'Date:',
                                                style: setTextStyle(
                                                    11, FontWeight.w600),
                                              ),
                                              Text(
                                                '12-01-2023',
                                                style: setTextStyle(
                                                    11, FontWeight.w400),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                'Author:',
                                                style: setTextStyle(
                                                    11, FontWeight.w600),
                                              ),
                                              Text(
                                                'Jack Jones',
                                                style: setTextStyle(
                                                    11, FontWeight.w400),
                                              ),
                                            ],
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5),
                                            child: Text(
                                              volunteerItem['desc'],
                                              style: setTextStyle(
                                                  9, FontWeight.w400),
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.centerRight,
                                            child: Container(
                                              padding: const EdgeInsets.only(
                                                  left: 14,
                                                  right: 14,
                                                  top: 2,
                                                  bottom: 2),
                                              decoration: containerWithBgBoader(
                                                  context,
                                                  fontColor: appColorYellow),
                                              child: Text(
                                                'View',
                                                style: setTextStyle(
                                                    12, FontWeight.w500),
                                              ),
                                            ),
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
              ],
            ),
          ),
        );
      })),
    );
  }

  deleteIdentity(identityItem) {
    var jsonUserEditData = {
      'tabName': 'nationalIdentifiers',
      'delId': identityItem?.id,
    };
    updateEmployeeDetails(context, Constants.userIdValue, jsonUserEditData,
            path: APIPath.updateQualifications)
        .then((val) {
      Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
      showSnackbar(context, 'data has been deleted.');
      // Navigator.pop(context);
    });
  }

  commonBottomSheet({edit = false, identityId}) {
    editAbout() {
      if (_volunteerFormKey.currentState!.validate()) {
        var jsonUserEditData = {
          'title': titleController.text,
          'publisher': publisherController.text, // Access text value
          'punlisherdate': publishDateController.text,
          'author': authorController.text,
          'description': descriptionController.text,

          'tabName': 'nationalIdentifiers',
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
                            Text("Add Publication",
                                style: setTextStyle(20, FontWeight.w600)),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 25),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: containerBoader(),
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
                                  textFieldTitle(title: 'Title')
                                ],
                              ),
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  decoration: containerBoader(),
                                  child: TextFormField(
                                    controller: publisherController,
                                    cursorColor: Colors.black,
                                    style: setTextStyle(14, FontWeight.w500),
                                    decoration: editInputDecoration,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please enter Publisher';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                textFieldTitle(title: 'Publisher')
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
                                      controller: publishDateController,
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
                                            publishDateController.text =
                                                formattedDate; //set output date to TextField value.
                                          });
                                        } else {
                                          print("Date is not selected");
                                        }
                                      },
                                    ),
                                  ),
                                  textFieldTitle(title: 'Publish Date')
                                ],
                              ),
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  decoration: containerBoader(),
                                  child: TextFormField(
                                    controller: authorController,
                                    cursorColor: Colors.black,
                                    style: setTextStyle(14, FontWeight.w500),
                                    decoration: editInputDecoration,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please enter Author';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                textFieldTitle(title: 'Author')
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
                                child:
                                    yellowRoundedButton(saveFunction, 'Save'),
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
        'title': titleController.text,
        'publisher': publisherController.text, // Access text value
        'punlisherdate': publishDateController.text,
        'author': authorController.text,
        'description': descriptionController.text,
        'tabName': 'qualification',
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
