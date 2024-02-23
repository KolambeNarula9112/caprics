import 'dart:io';
import 'dart:convert';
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
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as Path;
import 'package:provider/provider.dart';

class HonoursAwards extends StatefulWidget {
  EmployeeDetailsModels?  employeeDetailsModels;
  HonoursAwards({
    super.key,
    this.employeeDetailsModels,
  });

  @override
  State<HonoursAwards> createState() => _HonoursAwardsState();
}

class _HonoursAwardsState extends State<HonoursAwards> {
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
  late TextEditingController titleController,issuerController,issuerDateController,descriptionController;

  // ImageUpload
  String? base64Image;
  String proofTitle = 'Upload your Certificate';
  File? image;
  List imageFileList = [];
  Future pickImage(source, setState) async {
    try {
      var image1 = await ImagePicker().pickImage(source: source);
      if(image1 == null) return;
      final imageTemp = File(image1.path);
      List<int> imageBytes = imageTemp.readAsBytesSync();
      base64Image = base64Encode(imageBytes);
      List? path;

      setState(() {
        image = imageTemp;
        path = image!.path.split('/');
        proofTitle = path![path!.length-1].toString();
        imageFileList.add(File(image!.path));
      });
    } on PlatformException catch(e) {
      debugPrint('Failed to pick image: $e');
    }
  }

  late EmployeeDetailsModels  employeeData;

  @override
  Widget build(BuildContext context) {
    final fileName = image != null ? Path.basename(proofTitle) : 'Upload';
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Honours & Awards'),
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
                            onTap: (){
                              titleController = TextEditingController();
                              issuerController = TextEditingController();
                              issuerDateController = TextEditingController();
                              descriptionController = TextEditingController();
                              commonBottomSheet();
                            },
                            child: Align(
                                alignment: Alignment.centerRight,
                                child: addButtonWithCenterRight(context)
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            child: (value.employeeDetails?.staff?.honours == null || value.employeeDetails?.staff?.honours!.length == 0)
                                ? Align(
                                alignment: Alignment.center,
                                child: Text('Honours Data is Empty', style: setTextStyle(13, FontWeight.w400),))
                                :  ListView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: employeeData.staff?.honours?.length,
                                    itemBuilder: (context, index) {
                                      final volunteerItem = employeeData.staff?.honours?[index];
                                      return Padding(
                                        padding: const EdgeInsets.only(bottom: 10),
                                        child: Container(
                                          width: double.infinity,
                                          decoration: containerWithYellowBg(),
                                          child: Padding(
                                              padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 15),
                                              child: Column(
                                                children: [
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                    children: [
                                                      InkWell(
                                                          onTap: (){
                                                            titleController = TextEditingController(text:volunteerItem?.title);
                                                            issuerController = TextEditingController(text:volunteerItem?.issuer);
                                                            issuerDateController = TextEditingController(text: DateFormat('yyyy-MM-dd').format(DateTime.parse('${volunteerItem?.issueDate}')));
                                                            descriptionController = TextEditingController(text:volunteerItem?.desc);
                                                            commonBottomSheet(edit: true, awardId: volunteerItem,itemIndex: index);
                                                          },
                                                          child: Image.asset('assets/profileIcons/edit.png',height: 12,)),
                                                      const SizedBox(width: 10,),
                                                      InkWell(
                                                          onTap: (){
                                                            deleteIdentity(volunteerItem);
                                                          },
                                                          child: Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 12,)),
                                                    ],
                                                  ),
                                                  Row(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Image.asset('assets/profileIcons/award.png',height: 18,width: 18,),
                                                      const SizedBox(width: 8,),
                                                      Flexible(
                                                        child: Column(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            Text('${volunteerItem?.title}',style: setTextStyle(13, FontWeight.w600),),
                                                            Text('${volunteerItem?.issuer}',style: setTextStyle(13, FontWeight.w400),),
                                                            Row(
                                                              children: [
                                                                Text('Date:',style: setTextStyle(11, FontWeight.w600),),
                                                                Text(DateFormat('dd-MMM-yyyy').format(DateTime.parse('${volunteerItem?.issueDate}')),style: setTextStyle(11, FontWeight.w400),),
                                                              ],
                                                            ),
                                                            Padding(
                                                              padding: const EdgeInsets.symmetric(vertical: 5),
                                                              child: Text('${volunteerItem?.desc}',
                                                                style: setTextStyle(9, FontWeight.w400),),
                                                            ),
                                                            Align(
                                                              alignment: Alignment.centerRight,
                                                              child: Container(
                                                                padding: const EdgeInsets.only(left: 14,right: 14,top: 2,bottom: 2),
                                                                decoration:containerWithBgBoader(context,fontColor: appColorYellow),
                                                                child: Text('View',style: setTextStyle(12, FontWeight.w500),),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ],
                                              )
                                          ),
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
          )),
    );
  }
  commonBottomSheet({edit = false,awardId,itemIndex}){
    editAbout(){
      if(_volunteerFormKey.currentState!.validate()){
        Map<String, String> jsonUserEditData = {
          'title': titleController.text,
          'issuer': issuerController.text,
          'issueDate': issuerDateController.text,
          'desc': descriptionController.text,
          'tabName': 'honours',
          'editId': awardId.id
        };
        updateEmployeeDetailsWithListImage(
            context,
            Constants.userIdValue,
            jsonUserEditData,
            path: APIPath.updateAwards,
            filePath: imageFileList
        ).then((val) {
          Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
          showSnackbar(context, 'data has been Update.');
          Navigator.pop(context);
        });
      }
    }
    return showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: Colors.white,
        context: context,
        builder: (context) => Consumer<UpdateProvider>(
            builder: (context,value,child){
              return StatefulBuilder(
                  builder: (context, setState){
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(top: -45, right: 15,
                          child: InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: const Icon(Icons.close, size: 35, color: Colors.white,)),
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            color:Colors.white,
                            borderRadius: BorderRadius.vertical(top: Radius.circular(20),),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            child: Form(
                              key: _volunteerFormKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const SizedBox(height: 20,),
                                  Text("Add Honours & Awards", style: setTextStyle(20, FontWeight.w600)),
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
                                        textFieldTitle(title:'Title')
                                      ],
                                    ),
                                  ),
                                  Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Container(
                                        decoration: containerBorder(),
                                        child: TextFormField(
                                          controller: issuerController,
                                          cursorColor: Colors.black,
                                          style: setTextStyle(14, FontWeight.w500),
                                          decoration: editInputDecoration,
                                          validator: (value) {
                                            if (value!.isEmpty) {
                                              return 'Please enter Issuer';
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                      textFieldTitle(title:'Issuer')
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
                                            controller: issuerDateController,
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
                                                  issuerDateController.text = formattedDate; //set output date to TextField value.
                                                });
                                              } else {
                                                print("Date is not selected");
                                              }
                                            },
                                          ),
                                        ),
                                        textFieldTitle(title:'Issuer Date')
                                      ],
                                    ),
                                  ),
                                  Stack(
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
                                      textFieldTitle(title:'Description')
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 25),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: InkWell(
                                            onTap: (){
                                              showDialog(context: context, builder: (context){
                                                return AlertDialog(
                                                  title: const Text("Select a Image"),
                                                  titleTextStyle: setTextStyle(15, FontWeight.w500),
                                                  actionsOverflowButtonSpacing: 20,
                                                  actions: [
                                                    InkWell(
                                                      onTap: (){
                                                        Navigator.pop(context);
                                                      },
                                                      child: Padding(
                                                        padding: const EdgeInsets.all(8.0),
                                                        child: Text("Cancel", style: setTextStyle(15, FontWeight.w500),),),
                                                    )
                                                  ],
                                                  content: Column(
                                                    mainAxisSize: MainAxisSize.min,
                                                    crossAxisAlignment:CrossAxisAlignment.start,
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    children: [
                                                      InkWell(
                                                          onTap: (){
                                                            pickImage(ImageSource.camera,setState);
                                                            Navigator.pop(context);
                                                          },
                                                          child: const Text("Take Photo...",)
                                                      ),
                                                      const SizedBox(height: 20,),
                                                      InkWell(
                                                        onTap: (){
                                                          pickImage(ImageSource.gallery,setState);
                                                          Navigator.pop(context);
                                                        },
                                                        child: Text("Choose Image From Gallery",
                                                          style: setTextStyle(15, FontWeight.w500),),
                                                      )
                                                    ],
                                                  ),
                                                );
                                              });
                                            },
                                            child: Stack(
                                              alignment: Alignment.center,
                                              clipBehavior: Clip.none,
                                              children: [
                                                Container(
                                                  decoration: const BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(5)),),
                                                  child: Padding(
                                                    padding: const EdgeInsets.only(top: 10,bottom: 10,left: 8,right: 8),
                                                    child: Image.asset('assets/images/course.png',fit: BoxFit.cover,),
                                                  ),
                                                ),
                                                Positioned(
                                                  child: Container(
                                                    decoration:  BoxDecoration(
                                                        borderRadius: const BorderRadius.all(Radius.circular(5)),
                                                        color: appColorBlack.withOpacity(.85)
                                                    ),
                                                    child: const Padding(
                                                      padding: EdgeInsets.only(top: 19,bottom: 19,left: 22,right: 22),
                                                      child: Icon(Icons.add,color: Colors.white,),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 4,
                                          child: SizedBox(
                                              height: 80,
                                              child: edit == true
                                                  ? SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: [
                                                        ListView.builder(
                                                          shrinkWrap: true,
                                                          physics: NeverScrollableScrollPhysics(),
                                                          scrollDirection: Axis.horizontal,
                                                          itemCount: value.employeeDetails?.staff!.honours?[itemIndex].doc?.length,
                                                          itemBuilder: (context, index) {
                                                            final imageListItem = value.employeeDetails?.staff!.honours?[itemIndex].doc?[index];
                                                            print('phot@@${awardId?.doc.length}');
                                                            return Stack(
                                                                clipBehavior: Clip.none,
                                                                children:[
                                                                  Positioned(top: -12, right: 2,
                                                                    child: InkWell(
                                                                        onTap: () {
                                                                          deletePhoto(awardId,imageListItem);
                                                                          // setState(() {
                                                                          //   imageFileList.remove(imageFileList[index]);
                                                                          // });
                                                                        },
                                                                        child: const Icon(Icons.close, size: 20, color: Colors.black,)),
                                                                  ),
                                                                  Padding(
                                                                    padding: const EdgeInsets.all(8.0),
                                                                    child: Container(
                                                                        height: 70,
                                                                        width: 70,
                                                                        decoration: containerWithBgBoader(context,fontColor: appColorYellow,radius: 5.0),
                                                                        child: Padding(
                                                                          padding: const EdgeInsets.all(3),
                                                                          child: Image.network(Constants.capricsUploadsAPI + (imageListItem?.pic ?? ''),fit: BoxFit.cover),
                                                                          // Image.file(imageListItem,fit: BoxFit.cover,),
                                                                        )),
                                                                  ),
                                                                ]
                                                            );
                                                          },),
                                                        ListView.builder(
                                                          shrinkWrap: true,
                                                          physics: NeverScrollableScrollPhysics(),
                                                          scrollDirection: Axis.horizontal,
                                                          itemCount: imageFileList.length,
                                                          itemBuilder: (context, index) {
                                                            final imageListItem = imageFileList[index];
                                                            return Stack(
                                                                clipBehavior: Clip.none,
                                                                children:[
                                                                  Positioned(top: -12, right: 2,
                                                                    child: InkWell(
                                                                        onTap: () {
                                                                          setState(() {
                                                                            imageFileList.remove(imageFileList[index]);
                                                                          });
                                                                        },
                                                                        child: const Icon(Icons.close, size: 20, color: Colors.black,)),
                                                                  ),
                                                                  Padding(
                                                                    padding: const EdgeInsets.all(8.0),
                                                                    child: Container(
                                                                        height: 70,
                                                                        width: 70,
                                                                        decoration: containerWithBgBoader(context,fontColor: appColorYellow,radius: 5.0),
                                                                        child: Padding(
                                                                          padding: const EdgeInsets.all(3),
                                                                          child: Image.file(imageListItem,fit: BoxFit.cover,),
                                                                        )),
                                                                  ),
                                                                ]
                                                            );
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                  : ListView.builder(
                                                      shrinkWrap: true,
                                                      scrollDirection: Axis.horizontal,
                                                      itemCount: imageFileList.length,
                                                      itemBuilder: (context, index) {
                                                        final imageListItem = imageFileList[index];
                                                        return Stack(
                                                            clipBehavior: Clip.none,
                                                            children:[
                                                              Positioned(top: -12, right: 2,
                                                                child: InkWell(
                                                                    onTap: () {
                                                                      setState(() {
                                                                        imageFileList.remove(imageFileList[index]);
                                                                      });
                                                                    },
                                                                    child: const Icon(Icons.close, size: 20, color: Colors.black,)),
                                                              ),
                                                              Padding(
                                                                padding: const EdgeInsets.all(8.0),
                                                                child: Container(
                                                                    height: 70,
                                                                    width: 70,
                                                                    decoration: containerWithBgBoader(context,fontColor: appColorYellow,radius: 5.0),
                                                                    child: Padding(
                                                                      padding: const EdgeInsets.all(3),
                                                                      child: Image.file(imageListItem,fit: BoxFit.cover,),
                                                                    )),
                                                              ),
                                                            ]
                                                        );
                                                      },
                                              ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Align(alignment: Alignment.center,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                                      child: yellowRoundedButton(edit==false ? saveAbout : editAbout, 'Save'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  });
            }
        )
    ).whenComplete(() {
      imageFileList = [];
    });
  }
  deleteIdentity(aboutDelItem){
    var jsonUserEditData = {
      'tabName': 'honours',
      'delId': aboutDelItem?.id,
    };
    updateEmployeeDetails(
        context,
        Constants.userIdValue,
        jsonUserEditData,
        path: APIPath.updateAwards
    ).then((val) {
      Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
      showSnackbar(context, 'data has been deleted.');
      // Navigator.pop(context);
    });
  }
  deletePhoto(awardId,photoDelItem){
    var jsonUserEditData = {
      'tabName': 'honours',
      'editId': awardId.id,
      'photoDelId': photoDelItem?.id,
    };
    updateEmployeeDetails(
        context,
        Constants.userIdValue,
        jsonUserEditData,
        path: APIPath.updateAwards
    ).then((val) {
      Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
      showSnackbar(context, 'data has been deleted.');
      // Navigator.pop(context);
    });
  }

  saveAbout(){
    if(_volunteerFormKey.currentState!.validate()){
      var jsonUserEditData = {
        'title': titleController.text,
        'issuer': issuerController.text,
        'issueDate': issuerDateController.text,
        'desc': descriptionController.text,
        'tabName': 'honours',
      };
      updateEmployeeDetailsWithListImage(
          context,
          Constants.userIdValue,
          jsonUserEditData,
          path: APIPath.updateAwards,
          filePath: imageFileList
      ).then((val) {
        Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
        showSnackbar(context, 'data has been Update.');
        Navigator.pop(context);
      });

    }
  }
}
