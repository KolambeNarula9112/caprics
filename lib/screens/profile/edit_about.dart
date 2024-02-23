import 'dart:io';
import 'dart:convert';
import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/profileManagementsModels/emergency_details_models.dart';
import 'package:caprics/models/profileManagementsModels/employee_details_models.dart';
import 'package:caprics/services/profileManagement/get_employee_details_service.dart';
import 'package:caprics/services/profileManagement/update_employee_details.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBorder/containerDecorations.dart';
import 'package:path/path.dart' as Path;
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:provider/provider.dart';

class EditAbout extends StatefulWidget {
  EmployeeDetailsModels?  employeeDetailsDetails;
  EditAbout({
    this.employeeDetailsDetails,
    super.key
  });

  @override
  State<EditAbout> createState() => _EditAboutState();
}

class _EditAboutState extends State<EditAbout> {
  final _editFormKey = GlobalKey<FormState>();
  late TextEditingController firstNameController,lastNameController,emailController,mobileController;
  Country country= countries.firstWhere((element) => element.code == 'IN');
  final List<String> items = [
    'a',
    'b',
    'c',
  ];
  String? selectedStateValue;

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


  // salutations
  late EmployeeDetailsModels  employeeDetailsData;
  List? selectedSalutations;
  final List<List<String>> salutationsList = [];
  late final SalutationsDetailsModels salutationsDetails;


  @override
  void initState() {
    super.initState();

    employeeDetailsData = widget.employeeDetailsDetails!;
    firstNameController = TextEditingController(text: '${employeeDetailsData.staff?.userId?.fName}');
    lastNameController = TextEditingController(text: '${employeeDetailsData.staff?.userId?.lName}');
    emailController = TextEditingController(text: '${employeeDetailsData.staff?.userId?.email}');
    mobileController = TextEditingController(text: '${employeeDetailsData.staff?.userId!.mobileNumber}');

    getSalutationsDetails().then((value){
      salutationsDetails = value;
      for(var val in (value.lookupTypes![0].lookupValues ?? [])) {
        salutationsList.add([val.code, val.sId]);
      }
      for(var salutations in salutationsList) {
        if(salutations[1] == employeeDetailsData.staff?.salutation?.id) {
          selectedSalutations = salutations;
        //  print('idddddname@${salutations[1]}');
          break;
        }
      }

      if(mounted) {
        setState(() {
        });
      }
    });

  }
  @override
  Widget build(BuildContext context) {
    final fileName = image != null ? Path.basename(proofTitle) : 'Upload';
    print('namephoto@@ ${fileName}');

    return Consumer<UpdateProvider>(
        builder: (context,value,child){
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: getBackButtonAppBar(context, ''),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        // ClipRRect(
                        //     borderRadius: BorderRadius.circular(10000),
                        //     child: Image.file(File(image!.path),fit: BoxFit.fill, width: 50, height: 50,)),
                        // Container(
                        //   decoration: BoxDecoration(
                        //     color: Colors.red,
                        //     shape: BoxShape.circle
                        //   ),
                        //   child:
                        // ),
                        GestureDetector(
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
                          child: CircleAvatar(
                            radius: 55,
                            backgroundColor: appColorYellow,
                            child: image == null?
                            CircleAvatar(
                                radius: 52,
                                backgroundColor: Colors.white,
                                child: Container(
                                    padding: const EdgeInsets.all(3),
                                    decoration:const BoxDecoration(shape: BoxShape.circle, color: Colors.grey),
                                    child: const Image(image: AssetImage('assets/profileIcons/upload.png'),height: 25,)
                                )
                            ):
                            CircleAvatar(
                                radius: 52,
                                backgroundColor: appColorYellow,
                                foregroundImage: FileImage(File(image!.path))
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text('Upload File',style: setTextStyle(16, FontWeight.w500,appColorBlack.withOpacity(.50)),),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                          child: Form(
                              key: _editFormKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 10,bottom: 25),
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Container(
                                            decoration: containerBorder(),
                                            child: Padding(
                                              padding: const EdgeInsets.all(5),
                                              child: DropdownButton2(
                                                underline: Container(),
                                                isExpanded: true,
                                                items: salutationsList.map(( item) =>
                                                    DropdownMenuItem(
                                                      value: item,
                                                      child: Text(
                                                        item[0], style: setTextStyle(14, FontWeight.w500),
                                                      ),
                                                    ))
                                                    .toList(),
                                                hint: const Text('----'),
                                                value: selectedSalutations,
                                                onChanged: (value) {
                                                  setState(() {
                                                    selectedSalutations = value as List<String>;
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
                                        textFieldTitle(title: 'Salutation')
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 25),
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Container(
                                          decoration: containerBorder(),
                                          child: TextFormField(
                                            controller: firstNameController,
                                            cursorColor: Colors.black,
                                            style: setTextStyle(14, FontWeight.w500),
                                            decoration: editInputDecoration,
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return 'Please enter Name';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        textFieldTitle(title:'First Name')
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 25),
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Container(
                                          decoration: containerBorder(),
                                          child: TextFormField(
                                            controller: lastNameController,
                                            cursorColor: Colors.black,
                                            style: setTextStyle(14, FontWeight.w500),
                                            decoration: editInputDecoration,
                                            validator: (value) {
                                              if (value!.isEmpty) {
                                                return 'Please enter Last Name';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        textFieldTitle(title:'Last Name')
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 25),
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Container(
                                          decoration: containerBorder(),
                                          child: TextFormField(
                                            controller: emailController,
                                            cursorColor: Colors.black,
                                            style: setTextStyle(14, FontWeight.w500),
                                            decoration: editInputDecoration,
                                            validator: (email){
                                              if(email!.isEmpty) return 'Please enter email';
                                              return RegExp(
                                                  r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                                  .hasMatch(email)
                                                  ? null
                                                  : "Please enter a valid email";
                                            },
                                          ),
                                        ),
                                        textFieldTitle(title:'Email')
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 25),
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Container(
                                          decoration: containerBorder(),
                                          child:IntlPhoneField(
                                            controller: mobileController,
                                            initialCountryCode: 'IN',
                                            dropdownIcon: const Icon(Icons.keyboard_arrow_down_rounded,
                                              color:Colors.black,),
                                            showCountryFlag: false,
                                            cursorColor: Colors.white,
                                            textAlignVertical: TextAlignVertical.center,
                                            dropdownTextStyle: setTextStyle(13, FontWeight.w500),
                                            style: setTextStyle(13, FontWeight.w500),
                                            disableLengthCheck: true,
                                            autovalidateMode: AutovalidateMode.disabled,
                                            pickerDialogStyle: PickerDialogStyle(
                                                countryCodeStyle: setTextStyle(13, FontWeight.w500),
                                                countryNameStyle: setTextStyle(13, FontWeight.w500),
                                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                                searchFieldPadding: const EdgeInsets.all(0),
                                                searchFieldCursorColor: Colors.black,
                                                listTileDivider: const Divider(height: 0,)
                                            ),
                                            decoration: const InputDecoration(
                                              enabled: false,
                                              isDense: true,
                                              enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
                                              focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.transparent)),
                                              labelStyle: TextStyle(color: Colors.grey),
                                            ),

                                            //validateMobile(pho),
                                            onChanged: (no){
                                              setState(() {
                                              });
                                            },
                                            onCountryChanged: (cntry){
                                              setState(() {
                                                if(mobileController.text.length > cntry.maxLength) {
                                                  mobileController.text = mobileController.text.substring(0, cntry.maxLength);
                                                }
                                                country = cntry;
                                              });
                                            },
                                          ),
                                        ),
                                        textFieldTitle(title:'Phone No')
                                      ],
                                    ),
                                  ),
                                ],
                              )),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top:10,bottom: 20,left: 20,right: 20),
                          child:  yellowRoundedButton(editUpdate, 'Add'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }
    );


  }
  editUpdate() {
    if(_editFormKey.currentState!.validate() && image != null){
      Map<String,String> jsonUserEditData = {
        'fName': firstNameController.text,
        'lName': lastNameController.text,
        'email': emailController.text,
        'mobileNumber': mobileController.text,
        'salutation': selectedSalutations?[1],
      };
      updateDetailsWithImage(
          context,
          Constants.userIdValue,
          jsonUserEditData,
          filePath: image,
         imageFile: 'profilePic'
      ).then((val) {
        Provider.of<UpdateProvider>(context, listen: false).updateAbout(context);
        Navigator.pop(context);
      });

    }
  }
}
