import 'dart:convert';
import 'dart:io';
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
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as Path;
import 'package:provider/provider.dart';

class Certification extends StatefulWidget {
  EmployeeDetailsModels?  employeeDetailsModels;
  Certification({
    this.employeeDetailsModels,
    super.key
  });

  @override
  State<Certification> createState() => _CertificationState();
}

class _CertificationState extends State<Certification> {
  List certificateList = [
    {
      'certificate_name': 'Certificate Name',
      'image': 'assets/images/course.png'
    },
    {
      'certificate_name': 'Certificate Name',
      'image': 'assets/images/course.png'
    },
  ];
  final _certificateFormKey = GlobalKey<FormState>();
  late TextEditingController certificateNameController,organizationController,yearController,certificateUrlController;


  late EmployeeDetailsModels  employeeData;

  @override
  void initState() {
    super.initState();
   // data = widget.employeeDetailsModels!;



  }

  // ImageUpload
  String? base64Image;
  String proofTitle = 'Upload your Certificate';
  File? image;
  Future pickImage(source) async {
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
      });
    } on PlatformException catch(e) {
      debugPrint('Failed to pick image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final fileName = image != null ? Path.basename(proofTitle) : 'Upload';
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Certification'),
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
                              certificateNameController = TextEditingController();
                              organizationController = TextEditingController();
                              yearController = TextEditingController();
                              certificateUrlController = TextEditingController();
                              commonBottomSheet();
                            },
                            child: Align(
                                alignment: Alignment.center,
                                child: addButtonWithCenter(context: context)
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            child: (employeeData.staff?.certificate == null || employeeData.staff?.certificate!.length == 0)
                                ?  Align(
                                    alignment: Alignment.center,
                                    child: Text('Certificate Data is Empty',style: setTextStyle(13, FontWeight.w400),))
                                :  ListView.builder(
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount:employeeData.staff?.certificate?.length,
                                    itemBuilder: (context, index) {
                                      final certificateItem = employeeData.staff?.certificate?[index];
                                      return Padding(
                                        padding: const EdgeInsets.only(bottom: 10),
                                        child: Container(
                                          width: double.infinity,
                                          decoration: containerBoader(),
                                          child: Padding(
                                            padding: const EdgeInsets.all(12),
                                            child: Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  height: 70,
                                                  width: 70,
                                                  decoration: BoxDecoration(
                                                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                                                      color: appColorBlack.withOpacity(.50)
                                                  ),
                                                  child: Padding(
                                                    padding: const EdgeInsets.all(8.0),
                                                    child: Image.network(Constants.capricsUploadsAPI + (certificateItem?.doc ?? ''),fit: BoxFit.cover),
                                                  ),
                                                ),
                                                const SizedBox(width: 12,),
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text('${certificateItem?.name}',style: setTextStyle(12, FontWeight.w600),),
                                                    Text('${certificateItem?.organization} '
                                                        '${DateFormat('yyyy').format(DateTime.parse('${certificateItem?.year}'))}',
                                                      style: setTextStyle(9, FontWeight.w400),),
                                                    const SizedBox(height: 15,),
                                                    Container(
                                                      padding: const EdgeInsets.only(left: 16,right: 16,top: 3,bottom: 3),
                                                      decoration:containerWithBgBoader(context,fontColor: appColorYellow),
                                                      child: Text('View',style: setTextStyle(12, FontWeight.w500),),
                                                    ),

                                                  ],
                                                ),
                                                const Spacer(),
                                                Row(
                                                  children: [
                                                    InkWell(
                                                        onTap: (){
                                                          certificateNameController = TextEditingController(text: certificateItem?.name);
                                                          organizationController = TextEditingController(text: certificateItem?.organization);
                                                          yearController = TextEditingController(text: DateFormat('yyyy-MM-dd').format(DateTime.parse('${certificateItem?.year}')));
                                                          certificateUrlController = TextEditingController(text: certificateItem?.url);
                                                         commonBottomSheet(edit: true, certificateId: certificateItem,fileName:certificateItem?.doc.toString() );
                                                        },
                                                        child: Image.asset('assets/profileIcons/edit.png')),
                                                    const SizedBox(width: 10,),
                                                    InkWell(
                                                        onTap: (){
                                                         deleteIdentity(certificateItem);
                                                        },
                                                        child: Image.asset('assets/profileIcons/delete.png', color: appColorBlack, height: 15,)),
                                                  ],
                                                ),
                                              ],
                                            ),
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
  commonBottomSheet({edit = false,certificateId,fileName}){

    editAbout(){
      if(_certificateFormKey.currentState!.validate()){
        Map<String, String> jsonUserEditData = {
          'name': certificateNameController.text,
          'organization': organizationController.text,
          'year': yearController.text,
          'url': certificateUrlController.text,
          'tabName': 'certificate',
          'editId': certificateId.id
        };
        updateDetailsWithImage(
            context,
            Constants.userIdValue,
            jsonUserEditData,
            path: APIPath.updateQualifications,
            filePath: image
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
        builder: (context) => StatefulBuilder(
            builder: (context,setState){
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
                        child: const Icon(Icons.close, size: 35, color: Colors.white,)),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      color:Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Form(
                        key: _certificateFormKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 20,),
                            Text("Add Certificate", style: setTextStyle(20, FontWeight.w600)),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 25),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: containerBoader(),
                                    child: TextFormField(
                                      controller: certificateNameController,
                                      cursorColor: Colors.black,
                                      style: setTextStyle(14, FontWeight.w500),
                                      decoration: editInputDecoration,
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return 'Please enter Certificate Name';
                                        }
                                        return null;
                                      },
                                    ),
                                  ),
                                  textFieldTitle(title:'Certificate Name')
                                ],
                              ),
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  decoration: containerBoader(),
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
                                textFieldTitle(title:'Organization')
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 25),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    decoration: containerBoader(),
                                    child:TextFormField(
                                      controller: yearController,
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
                                          DateFormat('yyyy-MM-dd').format(pickedDate);
                                          setState(() {
                                            yearController.text = formattedDate; //set output date to TextField value.
                                          });
                                        } else {
                                          print("Date is not selected");
                                        }
                                      },
                                    ),
                                  ),
                                  textFieldTitle(title:'Year')
                                ],
                              ),
                            ),
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  decoration: containerBoader(),
                                  child: TextFormField(
                                    controller: certificateUrlController,
                                    cursorColor: Colors.black,
                                    style: setTextStyle(14, FontWeight.w500),
                                    decoration: editInputDecoration,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return 'Please enter Certificate Url';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                textFieldTitle(title:'Certificate Url')
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 25),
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
                                                pickImage(ImageSource.camera);
                                                Navigator.pop(context);
                                              },
                                              child: Text("Take Photo...",)),
                                          const SizedBox(height: 20,),
                                          InkWell(
                                            onTap: (){
                                              pickImage(ImageSource.gallery);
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
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      decoration: containerBoader(),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 15),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Image.asset('assets/profileIcons/upload.png',height: 25,color: Colors.grey,),
                                            const SizedBox(width: 5,),
                                            Text('Upload Image',style: setTextStyle(12, FontWeight.w500),),
                                          ],
                                        ),
                                      ),
                                    ),
                                    textFieldTitle(title:'Upload')
                                  ],
                                ),
                              ),
                            ),

                            Align(alignment: Alignment.center,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                                child: yellowRoundedButton(edit==false ? addFunction : editAbout, 'Add'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            })
    );
  }
  deleteIdentity(aboutDelItem){
    var jsonUserEditData = {
      'tabName': 'certificate',
      'delId': aboutDelItem?.id,
    };
    updateEmployeeDetails(
        context,
        Constants.userIdValue,
        jsonUserEditData,
        path: APIPath.updateQualifications
    ).then((val) {
      Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
      showSnackbar(context, 'data has been deleted.');
      // Navigator.pop(context);
    });
  }
  addFunction(){
    if(_certificateFormKey.currentState!.validate()){
      var jsonUserEditData = {
        'name': certificateNameController.text,
        'organization': organizationController.text,
        'year': yearController.text,
        'url': certificateUrlController.text,
        'tabName': 'certificate',
      };

      updateDetailsWithImage(
          context,
          Constants.userIdValue,
          jsonUserEditData,
          path: APIPath.updateQualifications,
          filePath: image
      ).then((val) {
        Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
        showSnackbar(context, 'data has been Update.');
        Navigator.pop(context);
      });

    }
  }

}
