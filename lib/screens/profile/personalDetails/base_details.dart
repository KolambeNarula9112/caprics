import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as Path;
import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class BasicDetails extends StatefulWidget {
  const BasicDetails({super.key});

  @override
  State<BasicDetails> createState() => _BasicDetailsState();
}

class _BasicDetailsState extends State<BasicDetails> {
  final _editFormKey = GlobalKey<FormState>();
  late TextEditingController dobController,childreenController;
  final List<String> genderItems = [
    'Male',
    'female',
    'Other',
  ];
  final List<String> bloodItems = [
    'O+',
    'O-',
    'A+',
    'A-',
    'AB',
    'B+',
    'B-',
  ];
  final List<String> maitalStatusItems = [
    'Unmarried ',
    'Married',
  ];
  String? genderSelectedStateValue,bloodSelectedStateValue,countryName,maitalStatusStateValue;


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
    dobController = TextEditingController();
    childreenController = TextEditingController();
  }
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 20,),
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
                      decoration:const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey
                      ),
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
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          decoration: containerBoader(),
                          child: TextFormField(
                            controller: dobController,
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
                        textFieldTitle(title:'DOB')
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 25),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                              decoration: containerBoader(),
                              child: Padding(
                                padding: const EdgeInsets.all(5),
                                child: DropdownButton2<String>(
                                  underline: Container(),
                                  isExpanded: true,
                                  items: genderItems.map((String item) =>
                                      DropdownMenuItem<String>(
                                        value: item,
                                        child: Text(
                                          item, style: setTextStyle(14, FontWeight.w500),
                                          // overflow: TextOverflow.ellipsis,
                                        ),
                                      ))
                                      .toList(),
                                  value: genderSelectedStateValue,
                                  onChanged: (String? value) {
                                    setState(() {
                                      genderSelectedStateValue = value;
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
                          textFieldTitle(title:'Gender')
                        ],
                      ),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                            decoration: containerBoader(),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: DropdownButton2<String>(
                                underline: Container(),
                                isExpanded: true,
                                items: bloodItems.map((String item) =>
                                    DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(
                                        item, style: setTextStyle(14, FontWeight.w500),
                                        // overflow: TextOverflow.ellipsis,
                                      ),
                                    ))
                                    .toList(),
                                value: bloodSelectedStateValue,
                                onChanged: (String? value) {
                                  setState(() {
                                    bloodSelectedStateValue = value;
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
                        textFieldTitle(title:'Blood Group')
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 25),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: double.infinity,
                              decoration: containerBoader(),
                            child: InkWell(
                              onTap: (){
                                showCountryPicker(
                                    context: context,
                                    showPhoneCode: false,
                                    onSelect: (Country country){
                                      setState(() {
                                        countryName = (country.displayNameNoCountryCode);
                                      });

                                      // print('Select_country@@@: $countryName');
                                    },
                                  countryListTheme: CountryListThemeData(
                                    bottomSheetHeight: 500,
                                    // Optional. Sets the border radius for the bottomsheet.
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(20),
                                      topRight: Radius.circular(20),
                                    ),
                                    // Optional. Styles the search field.
                                    inputDecoration: InputDecoration(
                                      labelText: 'Search',
                                      hintText: 'Start typing to search',
                                      prefixIcon: const Icon(Icons.search),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: const Color(0xFF8C98A8).withOpacity(0.2),
                                        ),
                                      ),
                                    ),
                                    // Optional. Styles the text in the search field
                                    searchTextStyle: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 18,
                                    ),
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(top: 15,bottom: 15,left: 20,right: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(countryName != null ? countryName.toString() :'Select Nationality' ,
                                      style: setTextStyle(14, FontWeight.w500),),
                                    const Icon(Icons.keyboard_arrow_down)
                                  ],
                                ),
                              ),
                            )
                          ),
                          textFieldTitle(title:'Nationality')
                        ],
                      ),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                            decoration: containerBoader(),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: DropdownButton2<String>(
                                underline: Container(),
                                isExpanded: true,
                                items: maitalStatusItems.map((String item) =>
                                    DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(
                                        item, style: setTextStyle(14, FontWeight.w500),
                                        // overflow: TextOverflow.ellipsis,
                                      ),
                                    ))
                                    .toList(),
                                value: maitalStatusStateValue,
                                onChanged: (String? value) {
                                  setState(() {
                                    maitalStatusStateValue = value;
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
                        textFieldTitle(title:'Marital Status')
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
                              controller: childreenController,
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
                          textFieldTitle(title:'No. of Children')
                        ],
                      ),
                    ),
                    yellowRoundedButton(nextFunction, 'Next'),
                  ],
                )),
          ),
        ],
      ),
    );
  }
  nextFunction() {

  }
}
