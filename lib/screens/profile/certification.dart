import 'dart:convert';
import 'dart:io';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/stateManagementProviders/about_me_provider.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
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


    certificateNameController = TextEditingController();
    organizationController = TextEditingController();
    yearController = TextEditingController();
    certificateUrlController = TextEditingController();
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
   // print('upload@@@$fileName');
    return Consumer<UpdateProvider>(
        builder: (context,value,child){
          employeeData = value.employeeDetails!;
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: getBackButtonAppBar(context, 'Certification'),
            body: SafeArea(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        InkWell(
                          onTap: (){
                            showModalBottomSheet(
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
                                                            child: TextFormField(
                                                              controller: yearController,
                                                              cursorColor: Colors.black,
                                                              style: setTextStyle(14, FontWeight.w500),
                                                              decoration: editInputDecoration,
                                                              validator: (value) {
                                                                if (value!.isEmpty) {
                                                                  return 'Please enter Year';
                                                                }
                                                                return null;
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
                                                                padding: EdgeInsets.symmetric(vertical: 15),
                                                                child: Row(
                                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                                  children: [
                                                                    Image.asset('assets/profileIcons/upload.png',height: 25,color: Colors.grey,),
                                                                    const SizedBox(width: 5,),
                                                                    Text(fileName,style: setTextStyle(12, FontWeight.w500),),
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
                                                        child: yellowRoundedButton(addFuntion, 'Add'),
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
                          },
                          child: Align(
                              alignment: Alignment.center,
                              child: addButtonWithCenter(context: context)
                          ),
                        ),
                        const SizedBox(height: 20,),
                        // Padding(
                        //   padding: const EdgeInsets.only(top: 15),
                        //   child: data.staff?.documents?.length!= null
                        //       ? ListView.builder(
                        //     shrinkWrap: true,
                        //     physics: const NeverScrollableScrollPhysics(),
                        //     itemCount: data.staff?.documents?.length ,
                        //     itemBuilder: (context, index){
                        //       final documentItem = data.staff?.documents?[index];
                        //       return  Padding(
                        //         padding: const EdgeInsets.only(bottom: 10),
                        //         child: Container(
                        //           width: double.infinity,
                        //           decoration: containerBoader(),
                        //           child: Padding(
                        //             padding: const EdgeInsets.all(12),
                        //             child: Row(
                        //               crossAxisAlignment: CrossAxisAlignment.start,
                        //               children: [
                        //                 Container(
                        //                   decoration: BoxDecoration(
                        //                       borderRadius: const BorderRadius.all(Radius.circular(12)),
                        //                       color: appColorBlack.withOpacity(.50)
                        //                   ),
                        //                   child: Padding(
                        //                     padding: const EdgeInsets.all(8.0),
                        //                     child: Image.asset('assets/images/course.png',height: 45,),
                        //                   ),
                        //                 ),
                        //                 const SizedBox(width: 12,),
                        //                 Column(
                        //                   crossAxisAlignment: CrossAxisAlignment.start,
                        //                   children: [
                        //                     Text('${documentItem?.documentName}',style: setTextStyle(12, FontWeight.w600),),
                        //                     Text('${documentItem?.}',style: setTextStyle(9, FontWeight.w400),),
                        //                     const SizedBox(height: 15,),
                        //                     Container(
                        //                       padding: const EdgeInsets.only(left: 16,right: 16,top: 3,bottom: 3),
                        //                       decoration:containerWithBgBoader(context,fontColor: appColorYellow),
                        //                       child: Text('View',style: setTextStyle(12, FontWeight.w500),),
                        //
                        //                     ),
                        //
                        //                   ],
                        //                 )
                        //               ],
                        //             ),
                        //           ),
                        //         ),
                        //       );
                        //     },
                        //   )
                        //       : Align(
                        //       alignment: Alignment.center,
                        //       child: Text('Qualification Data is Empty',style: setTextStyle(13, FontWeight.w400),)),
                        // ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          child: (employeeData.staff?.documents == null || employeeData.staff?.documents!.length == 0)
                              ?  Align(
                              alignment: Alignment.center,
                              child: Text('Document Data is Empty',style: setTextStyle(13, FontWeight.w400),))
                              :  ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount:employeeData.staff?.documents?.length,
                                  itemBuilder: (context, index) {
                                    final documentsItem = employeeData.staff?.documents?[index];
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
                                                decoration: BoxDecoration(
                                                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                                                    color: appColorBlack.withOpacity(.50)
                                                ),
                                                child: Padding(
                                                  padding: const EdgeInsets.all(8.0),
                                                  child: Image.asset('assets/images/course.png',height: 45,),
                                                ),
                                              ),
                                              const SizedBox(width: 12,),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text('${documentsItem?.documentName}',style: setTextStyle(12, FontWeight.w600),),
                                                  Text('${documentsItem?.issueAuthority}  ,${documentsItem?.issuedDate}',style: setTextStyle(9, FontWeight.w400),),
                                                  const SizedBox(height: 15,),
                                                  Container(
                                                    padding: const EdgeInsets.only(left: 16,right: 16,top: 3,bottom: 3),
                                                    decoration:containerWithBgBoader(context,fontColor: appColorYellow),
                                                    child: Text('View',style: setTextStyle(12, FontWeight.w500),),

                                                  ),

                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                          ),
                        ),




                      ],
                    ),
                  ),
                )
            ),
          );
        });
  }
  addFuntion() {
    // print('upload@@@$fileName');
  }

}
