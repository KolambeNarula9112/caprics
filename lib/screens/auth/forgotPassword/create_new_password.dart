import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/auth/forgotPassword/forgot_password_screen.dart';
import 'package:caprics/screens/auth/forgotPassword/verify_otp.dart';
import 'package:caprics/services/auth/forgotPassword/create_new_password.dart';
import 'package:caprics/services/auth/forgotPassword/verify_otp.dart';
import 'package:caprics/widgets/auth_screens_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CreateNewPassword extends StatefulWidget {
  final String email, otp;
  const CreateNewPassword({required this.email, required this.otp, super.key});

  @override
  State<CreateNewPassword> createState() => _CreateNewPasswordState();
}

class _CreateNewPasswordState extends State<CreateNewPassword> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmNewPasswordController = TextEditingController();
  late Future future;

  bool showNewPassword = false, showConfirmNewPassword = false;

  @override
  void initState() {
    super.initState();
    future = verifyOTP(context, widget.email, widget.otp);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: FutureBuilder(
            future: future,
            builder: (context, snapshot) {
              if(snapshot.hasError) {
                // debugPrint('1');
                return const ForgotPasswordScreen(otpGenerationFailed: true, errorMsg: 'Couldn\'t generate otp, please try again!',);
              } else if(!snapshot.hasData) {
                // debugPrint('2');
                return Center(child: CircularProgressIndicator(color: appColorYellow,),);
              } else if(snapshot.hasData) {
                if(snapshot.data.toString() == 'true'){
                  // debugPrint('3');
                  return SingleChildScrollView(
                    child: Form(
                      key:  _formKey,
                      child: Column(
                        children: [
                          logoAndTitle('Create New Password'),
                          const SizedBox(height: 20,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 38.0),
                            child: Column(
                              children: [
                                TextFormField(
                                  controller: newPasswordController,
                                  cursorColor: Colors.black,
                                  textAlignVertical: TextAlignVertical.center,
                                  obscureText: !showNewPassword,
                                  decoration: textInputDecoration.copyWith(
                                      hintText: 'Enter New Password',
                                      hintStyle: setTextStyle(16, FontWeight.w500, Colors.black.withOpacity(0.5)),
                                      prefixIcon: Padding(
                                        padding: const EdgeInsets.only(left: 15, right: 25),
                                        child: Image.asset('assets/icons/password.png'),
                                      ),
                                      prefixIconConstraints: const BoxConstraints(
                                        maxHeight: 20,
                                      ),
                                      suffixIcon: GestureDetector(
                                        onTap: (){
                                          setState(() {
                                            showNewPassword = !showNewPassword;
                                          });
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 15, right: 20),
                                          child: showNewPassword? SvgPicture.asset('assets/icons/passwordHide.svg'): Image.asset('assets/icons/passwordShow.png'),
                                        ),
                                      ),
                                      suffixIconConstraints: const BoxConstraints(
                                        maxHeight: 15,
                                      )),

                                  validator: (password) {
                                    RegExp regex = RegExp(
                                        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#$&*~]).{8,}$');
                                    if (password!.isEmpty) {
                                      return 'Please enter password';
                                    } else {
                                      if (!regex.hasMatch(password)) {
                                        return 'Required Format:\n1.Minimum 1 upper case.\n2.Minimum 1 lowercase.\n3.Minimum 1 numeric number.\n4.Minimum 1 special character,\n   common allowed characters ( ! @ # \$ & * ~ ).';
                                      } else {
                                        return null;
                                      }
                                    }
                                  },
                                  style: setTextStyle(14.0, FontWeight.w400),
                                ),
                                const SizedBox(height: 30,),
                                TextFormField(
                                  controller: confirmNewPasswordController,
                                  cursorColor: Colors.black,
                                  textAlignVertical: TextAlignVertical.center,
                                  obscureText: !showConfirmNewPassword,
                                  decoration: textInputDecoration.copyWith(
                                      hintText: 'Confirm New Password',
                                      hintStyle: setTextStyle(16, FontWeight.w500, Colors.black.withOpacity(0.5)),
                                      prefixIcon: Padding(
                                        padding: const EdgeInsets.only(left: 15, right: 25),
                                        child: Image.asset('assets/icons/password.png'),
                                      ),
                                      prefixIconConstraints: const BoxConstraints(
                                        maxHeight: 20,
                                      ),
                                      suffixIcon: GestureDetector(
                                        onTap: (){
                                          setState(() {
                                            showConfirmNewPassword = !showConfirmNewPassword;
                                          });
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 15, right: 20),
                                          child: showConfirmNewPassword? SvgPicture.asset('assets/icons/passwordHide.svg'): Image.asset('assets/icons/passwordShow.png'),
                                        ),
                                      ),
                                      suffixIconConstraints: const BoxConstraints(
                                        maxHeight: 15,
                                      )),

                                  validator: (password) {

                                    if (password!.isEmpty) {
                                      return 'Please confirm new password';
                                    } else {
                                      if (newPasswordController.text != password) {
                                        return 'Password does not match.';
                                      } else {
                                        return null;
                                      }
                                    }
                                  },
                                  style: setTextStyle(14.0, FontWeight.w400),
                                ),
                                const SizedBox(height: 30,),
                                yellowRoundedButton(createPassword, 'Create Password'),
                                const SizedBox(height: 25,),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                } else {
                  // debugPrint('4');
                  return VerifyOtp(email: widget.email, incorrectOTP: true, errorMsg: snapshot.data.toString(),);
                }
              }
              return const SizedBox.shrink();
            }
        )

      ),
    );
  }

  createPassword() {
    if(_formKey.currentState!.validate()){
      createNewPassword(context, widget.email, newPasswordController.text);
    }
  }
}
