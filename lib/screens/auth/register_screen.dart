import 'package:caprics/screens/auth/login_screen.dart';
import 'package:caprics/services/auth/register.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/auth_screens_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:caprics/widgets/textWidgets/intro_welcome_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterState();
}

class _RegisterState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool showPassword = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key:  _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                logoAndTitle('Register'),
                const SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 38.0),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: emailController,
                        cursorColor: Colors.black,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: textInputDecoration.copyWith(
                            hintText: 'Email',
                            hintStyle: setTextStyle(16, FontWeight.w500, Colors.black.withOpacity(0.5)),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 15, right: 25),
                              child: Image.asset('assets/icons/email.png'),
                            ),
                            prefixIconConstraints: const BoxConstraints(
                              maxHeight: 16,
                              // maxWidth: 60
                            )
                        ),
                        validator: (email){
                          if(email!.isEmpty) return 'Please enter email';
                          return RegExp(
                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                              .hasMatch(email)
                              ? null
                              : "Please enter a valid email";
                        },
                        style: setTextStyle(14.0, FontWeight.w400),
                      ),
                      const SizedBox(height: 20,),
                      TextFormField(
                        controller: nameController,
                        cursorColor: Colors.black,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: textInputDecoration.copyWith(
                            hintText: 'Name',
                            hintStyle: setTextStyle(16, FontWeight.w500, Colors.black.withOpacity(0.5)),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 15, right: 25),
                              child: Image.asset('assets/icons/name.png'),
                            ),
                            prefixIconConstraints: const BoxConstraints(
                              maxHeight: 16,
                              // maxWidth: 60
                            )
                        ),
                        validator: (name){
                          if(name!.isEmpty) return 'Please enter name';
                          return null;
                        },
                        style: setTextStyle(14.0, FontWeight.w400),
                      ),
                      const SizedBox(height: 20,),
                      TextFormField(
                        controller: phoneNumberController,
                        cursorColor: Colors.black,
                        textAlignVertical: TextAlignVertical.center,
                        keyboardType: TextInputType.number,
                        decoration: textInputDecoration.copyWith(
                            hintText: 'Phone Number',
                            hintStyle: setTextStyle(16, FontWeight.w500, Colors.black.withOpacity(0.5)),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(left: 15, right: 25),
                              child: Image.asset('assets/icons/phoneNumber.png'),
                            ),
                            prefixIconConstraints: const BoxConstraints(
                              maxHeight: 20,
                              // maxWidth: 60
                            )
                        ),
                        validator: (phone){
                          if(phone!.isEmpty) {
                            return 'Please enter phone no.';
                          } else if(phone.length!=10) {
                            return 'Phone No. must be 10 digits long';
                          }
                          return null;
                        },
                        style: setTextStyle(14.0, FontWeight.w400),
                      ),
                      const SizedBox(height: 20,),
                      TextFormField(
                        controller: passwordController,
                        cursorColor: Colors.black,
                        textAlignVertical: TextAlignVertical.center,
                        obscureText: !showPassword,
                        decoration: textInputDecoration.copyWith(
                            hintText: showPassword? 'Password': '********',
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
                                  showPassword = !showPassword;
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(left: 15, right: 20),
                                child: showPassword? SvgPicture.asset('assets/icons/passwordHide.svg'): Image.asset('assets/icons/passwordShow.png'),
                              ),
                            ),
                            suffixIconConstraints: const BoxConstraints(
                              maxHeight: 15,
                            )),
                        validator: (password) {
                          RegExp regex = RegExp(
                              r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');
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
                      yellowRoundedButton(registerValidation, 'Register'),
                      const SizedBox(
                        height: 25,
                      ),
                      Text(
                        'OR',
                        style: setTextStyle(20, FontWeight.w600),
                      ),
                      const SizedBox(
                        height: 18,
                      ),
                      GestureDetector(
                          onTap: () {
                            nextScreenReplacement(context, const LoginScreen());
                          },
                          child: Text(
                            'Login',
                            style: setTextStyle(20, FontWeight.w300,
                                Colors.black.withOpacity(0.58)),
                          )),
                    ],
                  ),
                ),
                const SizedBox(height: 10,),
                socialMediaAuth(context)
              ],
            ),
          ),
        ),
      ),
    );
  }
  registerValidation() {
    if(_formKey.currentState!.validate()){
      register(context, emailController.text, passwordController.text, nameController.text, phoneNumberController.text);
    }
  }
}
