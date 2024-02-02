import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

import 'add_address.dart';

class EditContactDetails extends StatefulWidget {
  const EditContactDetails({super.key});

  @override
  State<EditContactDetails> createState() => _EditContactDetailsState();
}

class _EditContactDetailsState extends State<EditContactDetails> {
  final _editFormKey = GlobalKey<FormState>();
  late TextEditingController emailController,phoneNumberController,homeNumberController;
  void initState() {
    super.initState();
    emailController = TextEditingController();
    phoneNumberController = TextEditingController();
    homeNumberController = TextEditingController();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Contact Details'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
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
                        const SizedBox(height: 25,),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              decoration: containerBoader(),
                              child: TextFormField(
                                controller: phoneNumberController,
                                cursorColor: Colors.black,
                                keyboardType: TextInputType.number,
                                style: setTextStyle(14, FontWeight.w500),
                                decoration: editInputDecoration,
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return 'Please enter Phone Number';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            textFieldTitle(title:'Phone No')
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
                                  controller: homeNumberController,
                                  cursorColor: Colors.black,
                                  keyboardType: TextInputType.number,
                                  style: setTextStyle(14, FontWeight.w500),
                                  decoration: editInputDecoration,
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Please enter Home Number';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              textFieldTitle(title:' Home Phone No')
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: (){
                           nextScreen(context, const AddAddress());
                          },
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              padding: const EdgeInsets.only(left: 5,right: 5),
                              width: MediaQuery.of(context).size.width*.20,
                              decoration:containerWithBgBoader(context,fontColor: appColorYellow),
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
                        Text('Address',style: setTextStyle(18, FontWeight.w600),),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(Radius.circular(10)),
                                color:appColorYellow.withOpacity(.30)
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: MediaQuery.of(context).size.width*.3,
                                      decoration: containerWithBgBoader(context,fontColor: appColorYellow),
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 8,bottom: 8,right: 10,left: 10),
                                        child: Text('Permanent Address ',style: setTextStyle(8, FontWeight.w600),textAlign: TextAlign.center,),
                                      ),
                                    ),
                                    const Spacer(),
                                    Image.asset('assets/profileIcons/edit.png'),
                                    const SizedBox(width: 15,),
                                    Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 15,),
                                  ],
                                ),
                                const SizedBox(height: 10,),
                                Text('E1,First Floor ,Sector 3, Noida Uttar Pradesh,201301'
                                    '',style: setTextStyle(15, FontWeight.w500),)
                              ],
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              borderRadius: const BorderRadius.all(Radius.circular(10)),
                              color:appColorYellow.withOpacity(.30)
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    decoration: containerWithBgBoader(context,fontColor: appColorYellow),
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 8,bottom: 8,right: 10,left: 10),
                                      child: Text('correspondence Address ',style: setTextStyle(8, FontWeight.w600),textAlign: TextAlign.center,),
                                    ),
                                  ),
                                  const Spacer(),
                                  Image.asset('assets/profileIcons/edit.png'),
                                  const SizedBox(width: 15,),
                                  Image.asset('assets/profileIcons/delete.png',color: appColorBlack,height: 15,),
                                ],
                              ),
                              const SizedBox(height: 10,),
                              Text('E1,First Floor ,Sector 3, Noida Uttar Pradesh,201301'
                                  '',style: setTextStyle(15, FontWeight.w500),)
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
