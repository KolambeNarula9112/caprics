import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/profileManagement/update_employee_details.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class MyPublication extends StatefulWidget {
  final bool edit;
  EmployeeDetailsModels? employeeDetailsModels;
  MyPublication({
    this.employeeDetailsModels,
    this.edit = false,
    super.key,
  });

  @override
  State<MyPublication> createState() => _MyPublicationState();
}

class _MyPublicationState extends State<MyPublication> {
  late Publication publication;
  // List publicationsList = [
  //   {
  //     'organization_name': 'Organization Name',
  //     'desc': 'Lorem ipsum dolor sit amet consectetur. Orci molestie gravida sit quam velit gravida facilisi placerat mi.'
  //         ' Lobortis enim diam purus dui faucibus orci a tristique laoreet. Sapien sit et eget in diam in malesuada pellentesque.'
  //         ' Praesent faucibus lectus.'
  //   },
  //   {
  //     'organization_name': 'Organization Name',
  //     'desc': 'Lorem ipsum dolor sit amet consectetur. Orci molestie gravida sit quam velit gravida facilisi placerat mi.'
  //         ' Lobortis enim diam purus dui faucibus orci a tristique laoreet. Sapien sit et eget in diam in malesuada pellentesque.'
  //         ' Praesent faucibus lectus.'
  //   },
  // ];
  final _publisherformKey = GlobalKey<FormState>();
  late TextEditingController titleController,
      publisherController,
      publishDateController,
      authorController,
      descriptionController;

  late EmployeeDetailsModels employeeData;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    publisherController = TextEditingController();
    publishDateController = TextEditingController();
    authorController = TextEditingController();
    descriptionController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'My Publication'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
            child: Consumer<UpdateProvider>(
                builder: (context,value,child){
                  if(value.employeeDetails != null) {
                    employeeData = value.employeeDetails!;
                    return Column(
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
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          child: (value.employeeDetails?.staff?.publication == null || value.employeeDetails?.staff?.publication!.length == 0)
                              ? Align(
                              alignment: Alignment.center,
                              child: Text('MyPublication Data is Empty', style: setTextStyle(13, FontWeight.w400),))
                              : ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: employeeData.staff!.publication?.length,
                                  itemBuilder: (context, index) {
                                    final publisherItem =
                                    employeeData.staff!.publication?[index];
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
                                                        titleController = TextEditingController(
                                                            text: publisherItem?.title);
                                                        publisherController =
                                                            TextEditingController(
                                                                text: publisherItem?.publisher);
                                                        publishDateController =
                                                            TextEditingController(
                                                                text:
                                                                publisherItem?.publishDate);
                                                        authorController =
                                                            TextEditingController(
                                                                text: publisherItem?.author);
                                                        descriptionController =
                                                            TextEditingController(
                                                                text: publisherItem?.desc);

                                                        commonBottomSheet(
                                                            edit: true,
                                                            identityId: publisherItem);
                                                      },
                                                      child: Image.asset(
                                                        'assets/profileIcons/edit.png',
                                                        height: 12,
                                                        width: 12,
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      width: 10,
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        deleteIdentity(publisherItem);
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
                                                            '${publisherItem?.title}',
                                                            //'Title',
                                                            style: setTextStyle(
                                                                13, FontWeight.w600),
                                                          ),
                                                          Text(
                                                            '${publisherItem?.publisher}',
                                                            // 'Publisher',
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
                                                                (() {
                                                                  try {
                                                                    final formattedDate = DateFormat(
                                                                        'dd-MMM-yyyy')
                                                                        .format(DateTime.parse(
                                                                        publisherItem!
                                                                            .publishDate!));
                                                                    return formattedDate;
                                                                  } catch (e) {
                                                                    print(
                                                                        'Error parsing date: $e');
                                                                    return 'Invalid date';
                                                                  }
                                                                })(),
                                                                style: setTextStyle(
                                                                    11, FontWeight.w400),
                                                              ),

                                                              // Text(
                                                              //   // // DateFormat('dd-MM-yyyy').format(
                                                              //   // DateFormat('dd-MMM-yyyy')
                                                              //   //     .format(  DateTime.parse(publisherItem?.publishDate ?? ''),),
                                                              //   // // '${publisherItem?.publishDate}',
                                                              //   // // '12-01-2023',
                                                              //   // style: setTextStyle(
                                                              //   //     11, FontWeight.w400),
                                                              // ),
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
                                                                '${publisherItem?.author}',
                                                                // 'Jack Jones',
                                                                style: setTextStyle(
                                                                    11, FontWeight.w400),
                                                              ),
                                                            ],
                                                          ),
                                                          Padding(
                                                            padding: const EdgeInsets.symmetric(
                                                                vertical: 5),
                                                            child: Text(
                                                              '${publisherItem?.desc}',
                                                              //publisherItem?['desc'],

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
                        ),


                      ],
                    );
                  }
                  return Center(child: CircularProgressIndicator(color: appColorYellow,),);
                }
            ),
          ),
        ),
      ),

      // SafeArea(
      //     child: Consumer<UpdateProvider>(builder: (context, value, child) {
      //   if (value.employeeDetails != null) {
      //     employeeData = value.employeeDetails!;
      //   }
      //   return SingleChildScrollView(
      //     child: Padding(
      //       padding: const EdgeInsets.symmetric(horizontal: 20),
      //       child: Column(
      //         children: [
      //           InkWell(
      //             onTap: () {
      //               titleController = TextEditingController();
      //               publisherController = TextEditingController();
      //               publishDateController = TextEditingController();
      //               authorController = TextEditingController();
      //               descriptionController = TextEditingController();
      //               commonBottomSheet();
      //             },
      //             child: Align(
      //                 alignment: Alignment.center,
      //                 child: addButtonWithCenter(context: context)),
      //           ),
      //           const SizedBox(
      //             height: 20,
      //           ),
      //           Padding(
      //             padding: const EdgeInsets.symmetric(vertical: 15),
      //             child: (value.employeeDetails?.staff?.skills == null || value.employeeDetails?.staff?.skills!.length == 0)
      //                 ? Align(
      //                 alignment: Alignment.center,
      //                 child: Text('MyPublication Data is Empty', style: setTextStyle(13, FontWeight.w400),))
      //                 : ListView.builder(
      //                     shrinkWrap: true,
      //                     physics: const NeverScrollableScrollPhysics(),
      //                     itemCount: employeeData.staff!.publication?.length,
      //                     itemBuilder: (context, index) {
      //                       final publisherItem =
      //                       employeeData.staff!.publication?[index];
      //                       return Padding(
      //                         padding: const EdgeInsets.only(bottom: 10),
      //                         child: Container(
      //                           width: double.infinity,
      //                           decoration: containerWithYellowBg(),
      //                           child: Padding(
      //                               padding: const EdgeInsets.only(
      //                                   left: 10, right: 10, top: 10, bottom: 15),
      //                               child: Column(
      //                                 children: [
      //                                   Row(
      //                                     mainAxisAlignment: MainAxisAlignment.end,
      //                                     children: [
      //                                       InkWell(
      //                                         onTap: () {
      //                                           titleController = TextEditingController(
      //                                               text: publisherItem?.title);
      //                                           publisherController =
      //                                               TextEditingController(
      //                                                   text: publisherItem?.publisher);
      //                                           publishDateController =
      //                                               TextEditingController(
      //                                                   text:
      //                                                   publisherItem?.publishDate);
      //                                           authorController =
      //                                               TextEditingController(
      //                                                   text: publisherItem?.author);
      //                                           descriptionController =
      //                                               TextEditingController(
      //                                                   text: publisherItem?.desc);
      //
      //                                           commonBottomSheet(
      //                                               edit: true,
      //                                               identityId: publisherItem);
      //                                         },
      //                                         child: Image.asset(
      //                                           'assets/profileIcons/edit.png',
      //                                           height: 12,
      //                                           width: 12,
      //                                         ),
      //                                       ),
      //                                       const SizedBox(
      //                                         width: 10,
      //                                       ),
      //                                       InkWell(
      //                                         onTap: () {
      //                                           deleteIdentity(publisherItem);
      //                                         },
      //                                         child: Image.asset(
      //                                           'assets/profileIcons/delete.png',
      //                                           color: appColorBlack,
      //                                           height: 12,
      //                                           width: 12,
      //                                         ),
      //                                       ),
      //                                     ],
      //                                   ),
      //                                   Row(
      //                                     crossAxisAlignment: CrossAxisAlignment.start,
      //                                     children: [
      //                                       Container(
      //                                         height: 8,
      //                                         width: 8,
      //                                         decoration: BoxDecoration(
      //                                             shape: BoxShape.circle,
      //                                             color: appColorYellow),
      //                                       ),
      //                                       const SizedBox(
      //                                         width: 8,
      //                                       ),
      //                                       Flexible(
      //                                         child: Column(
      //                                           crossAxisAlignment:
      //                                           CrossAxisAlignment.start,
      //                                           children: [
      //                                             Text(
      //                                               '${publisherItem?.title}',
      //                                               //'Title',
      //                                               style: setTextStyle(
      //                                                   13, FontWeight.w600),
      //                                             ),
      //                                             Text(
      //                                               '${publisherItem?.publisher}',
      //                                               // 'Publisher',
      //                                               style: setTextStyle(
      //                                                   13, FontWeight.w400),
      //                                             ),
      //                                             Row(
      //                                               children: [
      //                                                 Text(
      //                                                   'Date:',
      //                                                   style: setTextStyle(
      //                                                       11, FontWeight.w600),
      //                                                 ),
      //                                                 Text(
      //                                                   (() {
      //                                                     try {
      //                                                       final formattedDate = DateFormat(
      //                                                           'dd-MMM-yyyy')
      //                                                           .format(DateTime.parse(
      //                                                           publisherItem!
      //                                                               .publishDate!));
      //                                                       return formattedDate;
      //                                                     } catch (e) {
      //                                                       print(
      //                                                           'Error parsing date: $e');
      //                                                       return 'Invalid date';
      //                                                     }
      //                                                   })(),
      //                                                   style: setTextStyle(
      //                                                       11, FontWeight.w400),
      //                                                 ),
      //
      //                                                 // Text(
      //                                                 //   // // DateFormat('dd-MM-yyyy').format(
      //                                                 //   // DateFormat('dd-MMM-yyyy')
      //                                                 //   //     .format(  DateTime.parse(publisherItem?.publishDate ?? ''),),
      //                                                 //   // // '${publisherItem?.publishDate}',
      //                                                 //   // // '12-01-2023',
      //                                                 //   // style: setTextStyle(
      //                                                 //   //     11, FontWeight.w400),
      //                                                 // ),
      //                                               ],
      //                                             ),
      //                                             Row(
      //                                               children: [
      //                                                 Text(
      //                                                   'Author:',
      //                                                   style: setTextStyle(
      //                                                       11, FontWeight.w600),
      //                                                 ),
      //                                                 Text(
      //                                                   '${publisherItem?.author}',
      //                                                   // 'Jack Jones',
      //                                                   style: setTextStyle(
      //                                                       11, FontWeight.w400),
      //                                                 ),
      //                                               ],
      //                                             ),
      //                                             Padding(
      //                                               padding: const EdgeInsets.symmetric(
      //                                                   vertical: 5),
      //                                               child: Text(
      //                                                 '${publisherItem?.desc}',
      //                                                 //publisherItem?['desc'],
      //
      //                                                 style: setTextStyle(
      //                                                     9, FontWeight.w400),
      //                                               ),
      //                                             ),
      //                                             Align(
      //                                               alignment: Alignment.centerRight,
      //                                               child: Container(
      //                                                 padding: const EdgeInsets.only(
      //                                                     left: 14,
      //                                                     right: 14,
      //                                                     top: 2,
      //                                                     bottom: 2),
      //                                                 decoration: containerWithBgBoader(
      //                                                     context,
      //                                                     fontColor: appColorYellow),
      //                                                 child: Text(
      //                                                   'View',
      //                                                   style: setTextStyle(
      //                                                       12, FontWeight.w500),
      //                                                 ),
      //                                               ),
      //                                             ),
      //                                           ],
      //                                         ),
      //                                       )
      //                                     ],
      //                                   ),
      //                                 ],
      //                               )),
      //                         ),
      //                       );
      //                     },
      //             ),
      //           ),
      //
      //
      //         ],
      //       ),
      //     ),
      //   );
      // })),
    );
  }

  deleteIdentity(publisherItem) {
    if (publisherItem != null) {
      print('Deleting item with ID: ${publisherItem.id}');
      var jsonUserEditData = {
        'tabName': 'publication',
        'delId': publisherItem.id,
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
      if (_publisherformKey.currentState!.validate()) {
        var jsonUserEditData = {
          'title': titleController.text,
          'publisher': publisherController.text, // Access text value
          'publishDate': publishDateController.text,
          'author': authorController.text,
          'desc': descriptionController.text,

          'tabName': 'publication',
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
                        key: _publisherformKey,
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
                                  textFieldTitle(title: 'Title')
                                ],
                              ),
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  decoration: containerBorder(),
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
                                    decoration: containerBorder(),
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
                                  decoration: containerBorder(),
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
                                // yellowRoundedButton(saveFunction, 'Save'),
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
    if (_publisherformKey.currentState!.validate()) {
      var jsonUserEditData = {
        'title': titleController.text,
        'publisher': publisherController.text, // Access text value
        'publishDate': publishDateController.text,
        'author': authorController.text,
        'desc': descriptionController.text,
        'tabName': 'publication',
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
