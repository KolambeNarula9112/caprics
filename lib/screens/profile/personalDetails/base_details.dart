import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:country_picker/country_picker.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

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
  @override
  void initState() {
    // TODO: implement initState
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
          InkWell(
            onTap: (){

            },
            child: CircleAvatar(
              radius: 50,
              backgroundColor: appColorYellow,
              child: CircleAvatar(
                  radius: 48,
                  backgroundColor: Colors.white,
                  child:Container(
                    padding: const EdgeInsets.all(2),
                    decoration:const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey
                    ),
                    child:const Image(image: AssetImage('assets/profileIcons/upload.png'),height: 22,) ,
                  )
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
                      padding: const EdgeInsets.only(bottom: 25),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                              border:Border.all(color: Colors.grey),
                            ),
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
                          Positioned(
                              top: -8,
                              left: 15,
                              child: Container(
                                  color: Colors.white,
                                  child: Text('DOB',style: setTextStyle(13, FontWeight.w500),))
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 25),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                                border:Border.all(color: Colors.grey),
                              ),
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
                          Positioned(
                              top: -8,
                              left: 15,
                              child: Container(
                                  color: Colors.white,
                                  child: Text('Gender',style: setTextStyle(13, FontWeight.w500),))
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 25),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                                border:Border.all(color: Colors.grey),
                              ),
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
                          Positioned(
                              top: -8,
                              left: 15,
                              child: Container(
                                  color: Colors.white,
                                  child: Text('Blood Group',style: setTextStyle(13, FontWeight.w500),))
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 25),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                              border:Border.all(color: Colors.grey),
                            ),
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
                                    Icon(Icons.keyboard_arrow_down)
                                  ],
                                ),
                              ),
                            )
                            // TextFormField(
                            //   controller: dobController,
                            //   cursorColor: Colors.black,
                            //   style: setTextStyle(14, FontWeight.w500),
                            //   decoration: editInputDecoration,
                            //   validator: (value) {
                            //     if (value!.isEmpty) {
                            //       return 'Please enter Name';
                            //     }
                            //     return null;
                            //   },
                            // ),
                          ),
                          Positioned(
                              top: -8,
                              left: 15,
                              child: Container(
                                  color: Colors.white,
                                  child: Text('Nationality',style: setTextStyle(13, FontWeight.w500),))
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 25),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                                border:Border.all(color: Colors.grey),
                              ),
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
                          Positioned(
                              top: -8,
                              left: 15,
                              child: Container(
                                  color: Colors.white,
                                  child: Text('Marital Status',style: setTextStyle(13, FontWeight.w500),))
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 25),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                              border:Border.all(color: Colors.grey),
                              // color: Colors.grey
                            ),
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
                          Positioned(
                              top: -8,
                              left: 15,
                              child: Container(
                                  color: Colors.white,
                                  child: Text('No. of Children',style: setTextStyle(13, FontWeight.w500),))
                          )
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
