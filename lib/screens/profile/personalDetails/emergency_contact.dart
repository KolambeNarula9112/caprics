import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class EmergencyContact extends StatefulWidget {
  const EmergencyContact({super.key});

  @override
  State<EmergencyContact> createState() => _EmergencyContactState();
}

class _EmergencyContactState extends State<EmergencyContact> {
  List emergencyContactList = [
    {
      'name': "Jacob Jones",
      'image': 'assets/images/course.png',
      'mobile': "+91123456789",
      'email': "abc123@gmail.com",
      'primary': true,
    },
    {
      'name': "Jacob Jones",
      'image': 'assets/images/course.png',
      'mobile': "+91123456789",
      'email': "abc123@gmail.com",
      'primary': false,
    },
    {
      'name': "Jacob Jones",
      'image': 'assets/images/course.png',
      'mobile': "+91123456789",
      'email': "abc123@gmail.com",
      'primary': false,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
        child: Column(
          children: [
            InkWell(
              // onTap: (){
              //   showModalBottomSheet(
              //       isScrollControlled: true,
              //       backgroundColor: Colors.white,
              //       context: context,
              //       builder: (context) => StatefulBuilder(
              //           builder: (context,setState){
              //             return Stack(
              //               clipBehavior: Clip.none,
              //               children: [
              //                 Positioned(
              //                   top: -45,
              //                   right: 15,
              //                   child: InkWell(
              //                       onTap: () {
              //                         Navigator.pop(context);
              //                       },
              //                       child: Icon(Icons.close, size: 35, color: Colors.white,)),
              //                 ),
              //                 Container(
              //                   decoration: const BoxDecoration(
              //                     color:Colors.white,
              //                     borderRadius: BorderRadius.vertical(
              //                       top: Radius.circular(20),
              //                     ),
              //                   ),
              //                   child: Padding(
              //                     padding: const EdgeInsets.symmetric(horizontal: 18),
              //                     child: Form(
              //                       key: _identityFormKey,
              //                       child: Column(
              //                         crossAxisAlignment: CrossAxisAlignment.start,
              //                         mainAxisSize: MainAxisSize.min,
              //                         children: [
              //                           SizedBox(height: 20,),
              //                           Text("Add National Identifiers", style: setTextStyle(20, FontWeight.w600)),
              //                           Padding(
              //                             padding: const EdgeInsets.only(top:20,bottom: 25),
              //                             child: Stack(
              //                               clipBehavior: Clip.none,
              //                               children: [
              //                                 Container(
              //                                     width: double.infinity,
              //                                     decoration: BoxDecoration(
              //                                       borderRadius: BorderRadius.all(Radius.circular(10)),
              //                                       border:Border.all(color: Colors.grey),
              //                                     ),
              //                                     child: InkWell(
              //                                       onTap: (){
              //                                         showCountryPicker(
              //                                           context: context,
              //                                           showPhoneCode: false,
              //                                           onSelect: (Country country){
              //                                             setState(() {
              //                                               countryName = (country.displayNameNoCountryCode);
              //                                             });
              //
              //                                             // print('Select_country@@@: $countryName');
              //                                           },
              //                                           countryListTheme: CountryListThemeData(
              //                                             bottomSheetHeight: 500,
              //                                             // Optional. Sets the border radius for the bottomsheet.
              //                                             borderRadius: const BorderRadius.only(
              //                                               topLeft: Radius.circular(20),
              //                                               topRight: Radius.circular(20),
              //                                             ),
              //                                             // Optional. Styles the search field.
              //                                             inputDecoration: InputDecoration(
              //                                               labelText: 'Search',
              //                                               hintText: 'Start typing to search',
              //                                               prefixIcon: const Icon(Icons.search),
              //                                               border: OutlineInputBorder(
              //                                                 borderSide: BorderSide(
              //                                                   color: const Color(0xFF8C98A8).withOpacity(0.2),
              //                                                 ),
              //                                               ),
              //                                             ),
              //                                             // Optional. Styles the text in the search field
              //                                             searchTextStyle: const TextStyle(
              //                                               color: Colors.black,
              //                                               fontSize: 18,
              //                                             ),
              //                                           ),
              //                                         );
              //                                       },
              //                                       child: Padding(
              //                                         padding: const EdgeInsets.only(top: 15,bottom: 15,left: 20,right: 5),
              //                                         child: Row(
              //                                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //                                           children: [
              //                                             Text(countryName != null ? countryName.toString() :'Select Nationality' ,
              //                                               style: setTextStyle(14, FontWeight.w500),),
              //                                             Icon(Icons.keyboard_arrow_down)
              //                                           ],
              //                                         ),
              //                                       ),
              //                                     )
              //                                 ),
              //                                 Positioned(
              //                                     top: -8,
              //                                     left: 15,
              //                                     child: Container(
              //                                         color: Colors.white,
              //                                         child: Text('Country',style: setTextStyle(13, FontWeight.w500),))
              //                                 )
              //                               ],
              //                             ),
              //                           ),
              //                           Padding(
              //                             padding: const EdgeInsets.only(bottom: 25),
              //                             child: Stack(
              //                               clipBehavior: Clip.none,
              //                               children: [
              //                                 Container(
              //                                     decoration: BoxDecoration(
              //                                       borderRadius: const BorderRadius.all(Radius.circular(10)),
              //                                       border:Border.all(color: Colors.grey),
              //                                     ),
              //                                     child: Padding(
              //                                       padding: const EdgeInsets.all(5),
              //                                       child: DropdownButton2<String>(
              //                                         underline: Container(),
              //                                         isExpanded: true,
              //                                         items: idTypeItems.map((String item) =>
              //                                             DropdownMenuItem<String>(
              //                                               value: item,
              //                                               child: Text(
              //                                                 item, style: setTextStyle(14, FontWeight.w500),
              //                                                 // overflow: TextOverflow.ellipsis,
              //                                               ),
              //                                             ))
              //                                             .toList(),
              //                                         value: idTypeStateValue,
              //                                         onChanged: (String? value) {
              //                                           setState(() {
              //                                             idTypeStateValue = value;
              //                                           });
              //                                         },
              //                                         buttonStyleData: const ButtonStyleData(
              //                                           padding: EdgeInsets.only(left: 0, right: 0),
              //                                           elevation: 2,
              //                                         ),
              //                                         iconStyleData: const IconStyleData(
              //                                           icon: Icon(Icons.keyboard_arrow_down,),
              //                                           iconSize: 25,
              //                                           iconEnabledColor: Colors.black,
              //                                           iconDisabledColor: Colors.grey,
              //                                         ),
              //                                         dropdownStyleData: DropdownStyleData(
              //                                           padding: const EdgeInsets.only(left: 0, right: 0,),
              //                                           maxHeight: 200,
              //                                           decoration: const BoxDecoration(color: Colors.grey,),
              //                                           scrollbarTheme: ScrollbarThemeData(
              //                                             radius: const Radius.circular(40),
              //                                             thickness: MaterialStateProperty.all<double>(6),
              //                                             thumbVisibility: MaterialStateProperty.all<bool>(true),
              //                                           ),
              //                                         ),
              //                                         menuItemStyleData:
              //                                         const MenuItemStyleData(height: 40, padding: EdgeInsets.only(left: 14, right: 14),
              //                                         ),
              //                                       ),
              //                                     )
              //                                 ),
              //                                 Positioned(
              //                                     top: -8,
              //                                     left: 15,
              //                                     child: Container(
              //                                         color: Colors.white,
              //                                         child: Text('Id Type',style: setTextStyle(13, FontWeight.w500),))
              //                                 )
              //                               ],
              //                             ),
              //                           ),
              //                           Padding(
              //                             padding: const EdgeInsets.only(bottom: 25),
              //                             child: Stack(
              //                               clipBehavior: Clip.none,
              //                               children: [
              //                                 Container(
              //                                   decoration: BoxDecoration(
              //                                     borderRadius: BorderRadius.all(Radius.circular(10)),
              //                                     border:Border.all(color: Colors.grey),
              //                                   ),
              //                                   child: TextFormField(
              //                                     controller: idNumberController,
              //                                     cursorColor: Colors.black,
              //                                     style: setTextStyle(14, FontWeight.w500),
              //                                     decoration: editInputDecoration,
              //                                     validator: (value) {
              //                                       if (value!.isEmpty) {
              //                                         return 'Please enter Name';
              //                                       }
              //                                       return null;
              //                                     },
              //                                   ),
              //                                 ),
              //                                 Positioned(
              //                                     top: -8,
              //                                     left: 15,
              //                                     child: Container(
              //                                         color: Colors.white,
              //                                         child: Text('Id Number',style: setTextStyle(13, FontWeight.w500),))
              //                                 )
              //                               ],
              //                             ),
              //                           ),
              //                           Padding(
              //                             padding: const EdgeInsets.only(bottom: 25),
              //                             child: Stack(
              //                               clipBehavior: Clip.none,
              //                               children: [
              //                                 Container(
              //                                   decoration: BoxDecoration(
              //                                     borderRadius: BorderRadius.all(Radius.circular(10)),
              //                                     border:Border.all(color: Colors.grey),
              //                                   ),
              //                                   child: TextFormField(
              //                                     controller: issueDateController,
              //                                     style: TextStyle(color: appColorBlack,),
              //                                     decoration:
              //                                     withIconInputDecoration(
              //                                       const ImageIcon(
              //                                         AssetImage("assets/profileIcons/calender.png"),
              //                                         color: Colors.grey,
              //                                       ),),
              //                                     readOnly: true,
              //                                     onTap: () async {
              //                                       DateTime? pickedDate = await showDatePicker(
              //                                           context: context,
              //                                           initialDate: DateTime.now(),
              //                                           firstDate: DateTime(1900),
              //                                           lastDate: DateTime.now());
              //
              //                                       if (pickedDate != null) {
              //                                         String formattedDate =
              //                                         DateFormat('dd-MMM-yyyy').format(pickedDate);
              //                                         setState(() {
              //                                           issueDateController.text = formattedDate; //set output date to TextField value.
              //                                         });
              //                                       } else {
              //                                         print("Date is not selected");
              //                                       }
              //                                     },
              //                                   ),
              //                                 ),
              //                                 Positioned(
              //                                     top: -8,
              //                                     left: 15,
              //                                     child: Container(
              //                                         color: Colors.white,
              //                                         child: Text('Issue Date',style: setTextStyle(13, FontWeight.w500),))
              //                                 )
              //                               ],
              //                             ),
              //                           ),
              //                           Padding(
              //                             padding: const EdgeInsets.only(bottom: 25),
              //                             child: Stack(
              //                               clipBehavior: Clip.none,
              //                               children: [
              //                                 Container(
              //                                   decoration: BoxDecoration(
              //                                     borderRadius: const BorderRadius.all(Radius.circular(10)),
              //                                     border:Border.all(color: Colors.grey),
              //                                   ),
              //                                   child: TextFormField(
              //                                     controller: expireDateController,
              //                                     style: TextStyle(color: appColorBlack,),
              //                                     decoration:
              //                                     withIconInputDecoration(
              //                                       const ImageIcon(
              //                                         AssetImage("assets/profileIcons/calender.png"),
              //                                         color: Colors.grey,
              //                                       ),),
              //                                     readOnly: true,
              //                                     onTap: () async {
              //                                       DateTime? pickedDate = await showDatePicker(
              //                                           context: context,
              //                                           initialDate: DateTime.now(),
              //                                           firstDate: DateTime(1900),
              //                                           lastDate: DateTime.now());
              //
              //                                       if (pickedDate != null) {
              //                                         String formattedDate =
              //                                         DateFormat('dd-MMM-yyyy').format(pickedDate);
              //                                         setState(() {
              //                                           expireDateController.text = formattedDate; //set output date to TextField value.
              //                                         });
              //                                       } else {
              //                                         print("Date is not selected");
              //                                       }
              //                                     },
              //                                   ),
              //                                 ),
              //                                 Positioned(
              //                                     top: -8,
              //                                     left: 15,
              //                                     child: Container(
              //                                         color: Colors.white,
              //                                         child: Text('Expiry Date',style: setTextStyle(13, FontWeight.w500),))
              //                                 )
              //                               ],
              //                             ),
              //                           ),
              //                           Align(alignment: Alignment.center,
              //                             child: Padding(
              //                               padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 20),
              //                               child: yellowRoundedButton(saveAbout, 'Save'),
              //                             ),
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                   ),
              //                 ),
              //               ],
              //             );
              //           })
              //   );
              // },
              child: Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding: const EdgeInsets.only(left: 5,right: 5),
                  width: MediaQuery.of(context).size.width*.20,
                  decoration:containerBoader(context,fontColor: appColorYellow),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text('+',style: setTextStyle(20, FontWeight.w500),),
                      Text('Add',style: setTextStyle(15, FontWeight.w500),)
                    ],
                  ),

                ),
              ),
            ),
            const SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
              child: GridView.builder(
                  scrollDirection: Axis.vertical,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: emergencyContactList.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 5,
                    childAspectRatio: 10/11,
                    mainAxisSpacing: 8,
                  ),
                  itemBuilder: (context, index) {
                    final emergencyItem = emergencyContactList[index];
                    return Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: appColorYellow),
                          borderRadius: BorderRadius.circular(12)
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 5,right: 5,top: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                emergencyItem['primary']  ?
                                Container(
                                  width: MediaQuery.of(context).size.width*.1,
                                  decoration: containerBoader(context,fontColor: appColorGreen),
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 2,bottom: 2),
                                    child: Text('Primary',style: setTextStyle(5, FontWeight.w600),textAlign: TextAlign.center,),
                                  ),
                                ) :
                                Container(),
                                Container(
                                  width: MediaQuery.of(context).size.width*.1,
                                  decoration: containerBoader(context,fontColor: appColorYellow),
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 2,bottom: 2),
                                    child: Text('Mother',style: setTextStyle(5, FontWeight.w600),textAlign: TextAlign.center,),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          CircleAvatar(radius: 25, backgroundImage: AssetImage(emergencyItem['image']),),
                          const SizedBox(height: 5,),
                          Text(emergencyItem['name'],style: setTextStyle(12, FontWeight.w600),overflow: TextOverflow.ellipsis,),
                          Text(emergencyItem['mobile'],style: setTextStyle(8, FontWeight.w500,Colors.black.withOpacity(.60)),),
                          Text(emergencyItem['email'],style: setTextStyle(8, FontWeight.w500,Colors.black.withOpacity(.60)),),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Divider(color: Colors.grey, thickness: 1, height: 2,),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset('assets/profileIcons/edit.png'),
                              const SizedBox(width: 15,),
                              Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 15,),
                            ],
                          ),
                          const SizedBox(height: 10,),

                        ],
                      ),
                    );
                  }),
            ),

          ],
        ),
      ),
    );
  }
  saveAbout() {

  }
}
