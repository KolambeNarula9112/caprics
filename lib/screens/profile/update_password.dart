import 'dart:async';

import 'package:caprics/services/api/api_path.dart';
import 'package:caprics/services/profileManagement/update_employee_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/containerStyleBoarder/containerDecorations.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class UpdatePassword extends StatefulWidget {
  const UpdatePassword({super.key});

  @override
  State<UpdatePassword> createState() => _UpdatePasswordState();
}

class _UpdatePasswordState extends State<UpdatePassword> {
  final _updatePasswordFormKey = GlobalKey<FormState>();
  late TextEditingController oldPasswordController,newPasswordController,confirmPasswordController;
  bool oldPassword = false, newPassword = false, confirmPassword = false;
  @override
  void initState() {
    super.initState();
    oldPasswordController = TextEditingController();
    newPasswordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Update Password'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
            child: Column(
              children: [
                Form(
                    key: _updatePasswordFormKey,
                    child:Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                decoration: containerBorder(),
                                child: TextFormField(
                                  controller: oldPasswordController,
                                  cursorColor: Colors.black,
                                  textAlignVertical: TextAlignVertical.center,
                                  obscureText: !oldPassword,
                                  decoration: editInputDecoration.copyWith(
                                    hintText: oldPassword ? 'Password' : '********',
                                    hintStyle: setTextStyle(16, FontWeight.w500, Colors.black.withOpacity(0.5)),
                                    prefixIcon: Padding(
                                      padding: const EdgeInsets.only(left: 15, right: 25),
                                      child: Image.asset('assets/icons/password.png'),
                                    ),
                                    prefixIconConstraints: const BoxConstraints(
                                      maxHeight: 20,
                                    ),
                                    suffixIcon: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          oldPassword = !oldPassword;
                                        });
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 15, right: 20),
                                        child: oldPassword
                                            ? SvgPicture.asset(
                                            'assets/icons/passwordHide.svg')
                                            : Image.asset('assets/icons/passwordShow.png'),
                                      ),
                                    ),
                                    suffixIconConstraints: const BoxConstraints(
                                      maxHeight: 15,
                                    ),
                                  ),
                                  validator: (password) {
                                    if(password!.isEmpty){
                                      return 'Please enter Old Password';
                                    }
                                    return null;
                                  },
                                  // validator: (password){
                                  //   RegExp regex =
                                  //   RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#$&*~]).{8,}$');
                                  //   if (password!.isEmpty) {
                                  //     return 'Please enter password';
                                  //   } else {
                                  //     if (!regex.hasMatch(password)) {
                                  //       return 'Enter valid password';
                                  //     } else {
                                  //       return null;
                                  //     }
                                  //   }
                                  // },
                                  style: setTextStyle(14.0, FontWeight.w400),
                                ),
                              ),
                              textFieldTitle(title:'Old Password')
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 25),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                decoration: containerBorder(),
                                child: TextFormField(
                                  controller: newPasswordController,
                                  cursorColor: Colors.black,
                                  textAlignVertical: TextAlignVertical.center,
                                  obscureText: !newPassword,
                                  decoration: editInputDecoration.copyWith(
                                    hintText: newPassword ? 'Password' : '********',
                                    hintStyle: setTextStyle(16, FontWeight.w500, Colors.black.withOpacity(0.5)),
                                    prefixIcon: Padding(
                                      padding: const EdgeInsets.only(left: 15, right: 25),
                                      child: Image.asset('assets/icons/password.png'),
                                    ),
                                    prefixIconConstraints: const BoxConstraints(
                                      maxHeight: 20,
                                    ),
                                    suffixIcon: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          newPassword = !newPassword;
                                        });
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 15, right: 20),
                                        child: newPassword
                                            ? SvgPicture.asset(
                                            'assets/icons/passwordHide.svg')
                                            : Image.asset('assets/icons/passwordShow.png'),
                                      ),
                                    ),
                                    suffixIconConstraints: const BoxConstraints(
                                      maxHeight: 15,
                                    ),
                                  ),
                                  validator: (password) {
                                    if(password!.isEmpty){
                                      return 'Please enter New Password';
                                    }
                                    return null;
                                  },
                                  // validator: (password){
                                  //   RegExp regex =
                                  //   RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#$&*~]).{8,}$');
                                  //   if (password!.isEmpty) {
                                  //     return 'Please enter password';
                                  //   } else {
                                  //     if (!regex.hasMatch(password)) {
                                  //       return 'Enter valid password';
                                  //     } else {
                                  //       return null;
                                  //     }
                                  //   }
                                  // },
                                  style: setTextStyle(14.0, FontWeight.w400),
                                ),
                              ),
                              textFieldTitle(title:'New Password')
                            ],
                          ),
                        ),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              decoration: containerBorder(),
                              child: TextFormField(
                                controller: confirmPasswordController,
                                cursorColor: Colors.black,
                                textAlignVertical: TextAlignVertical.center,
                                obscureText: !confirmPassword,
                                decoration: editInputDecoration.copyWith(
                                  hintText: confirmPassword ? 'Password' : '********',
                                  hintStyle: setTextStyle(16, FontWeight.w500, Colors.black.withOpacity(0.5)),
                                  prefixIcon: Padding(
                                    padding: const EdgeInsets.only(left: 15, right: 25),
                                    child: Image.asset('assets/icons/password.png'),
                                  ),
                                  prefixIconConstraints: const BoxConstraints(
                                    maxHeight: 20,
                                  ),
                                  suffixIcon: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        confirmPassword = !confirmPassword;
                                      });
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 15, right: 20),
                                      child: confirmPassword
                                          ? SvgPicture.asset(
                                          'assets/icons/passwordHide.svg')
                                          : Image.asset('assets/icons/passwordShow.png'),
                                    ),
                                  ),
                                  suffixIconConstraints: const BoxConstraints(
                                    maxHeight: 15,
                                  ),
                                ),
                                validator: (password) {
                                  if(password!.isEmpty){
                                    return 'Please enter Confirm Password';
                                  }
                                  return null;
                                },
                                // validator: (password){
                                //   RegExp regex =
                                //   RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#$&*~]).{8,}$');
                                //   if (password!.isEmpty) {
                                //     return 'Please enter password';
                                //   } else {
                                //     if (!regex.hasMatch(password)) {
                                //       return 'Enter valid password';
                                //     } else {
                                //       return null;
                                //     }
                                //   }
                                // },
                                style: setTextStyle(14.0, FontWeight.w400),
                              ),
                            ),
                            textFieldTitle(title:'Confirm Password')
                          ],
                        ),
                      ],
                    ) )

              ],
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top:20,bottom: 20,left: 40,right: 40),
        child:  yellowRoundedButton(savePassword, 'Update Password'),
      ),
    );
  }
  savePassword(){
    if(_updatePasswordFormKey.currentState!.validate()){
      if(newPasswordController.text == confirmPasswordController.text){
        var jsonUpdatePassword = {
          'currentPassword' : oldPasswordController.text,
          'password' : newPasswordController.text,
        };
        updateEmployeeDetails(
            context,
            Constants.userIdValue,
            jsonUpdatePassword,
            path: APIPath.updatePassword
        ).then((val){
          if(val == 'failed'){
            showSnackbar(context, 'Current Password Not Matched');
          }
          else{
            showSnackbar(context, 'Password Updated Successfully');
            Timer(const Duration(seconds: 4), () {
              Navigator.pop(context);
            });

          }


        });

      }
      else{
        showSnackbar(context, 'password is not Same.');
      }
    }
  }
}
