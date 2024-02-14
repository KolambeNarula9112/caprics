import 'dart:io';
import 'dart:convert';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as Path;

class HonoursAwards extends StatefulWidget {
  const HonoursAwards({super.key});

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





  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    issuerController = TextEditingController();
    issuerDateController = TextEditingController();
    descriptionController = TextEditingController();
  }



  @override
  Widget build(BuildContext context) {
    final fileName = image != null ? Path.basename(proofTitle) : 'Upload';
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Honours & Awards'),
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
                                                    textFieldTitle(title:'Title')
                                                  ],
                                                ),
                                              ),
                                              Stack(
                                                clipBehavior: Clip.none,
                                                children: [
                                                  Container(
                                                    decoration: containerBoader(),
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
                                                      decoration: containerBoader(),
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
                                                              decoration: const BoxDecoration(
                                                                  borderRadius: BorderRadius.all(Radius.circular(5)),
                                                              ),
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
                                                        child: ListView.builder(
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




                                              // Center(
                                              //   child: image == null
                                              //       ? const Text('No image selected.')
                                              //       : Image.file(File(image!.path),height: 45,),
                                              // ),
                                              // Image(
                                              //   image: FileImage(image!),
                                              // ),
                                              Align(alignment: Alignment.center,
                                                child: Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
                                                  child: yellowRoundedButton(saveFunction, 'Save'),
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
                        alignment: Alignment.centerRight,
                        child: addButtonWithCenterRight(context)
                    ),
                  ),
                  const SizedBox(height: 20,),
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
                              padding: const EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 15),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Image.asset('assets/profileIcons/edit.png',height: 12,),

                                      const SizedBox(width: 10,),
                                      Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 12,),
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
                                            Text('Title',style: setTextStyle(13, FontWeight.w600),),
                                            Text('Issue',style: setTextStyle(13, FontWeight.w400),),
                                            Row(
                                              children: [
                                                Text('Date:',style: setTextStyle(11, FontWeight.w600),),
                                                Text('12-01-2023',style: setTextStyle(11, FontWeight.w400),),
                                              ],
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 5),
                                              child: Text(volunteerItem['desc'],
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
                ],
              ),
            ),
          )
      ),
    );
  }
  saveFunction() {

  }
}
