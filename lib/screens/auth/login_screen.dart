import 'package:caprics/screens/auth/forgotPassword/forgot_password_screen.dart';
import 'package:caprics/screens/auth/register_screen.dart';
import 'package:caprics/services/auth/login.dart';
import 'package:caprics/widgets/auth_screens_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginState();
}

class _LoginState extends State<LoginScreen> {
  final GlobalKey _containerKey = GlobalKey();
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool showPassword = false;
  var gapHeight = 10.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => getHeight());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        key: _containerKey,
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              logoAndTitle('Login'),
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 38.0),
                child: Column(
                  children: [
                    TextFormField(
                      cursorColor: Colors.black,
                      // textAlignVertical: TextAlignVertical.center,
                      decoration: textInputDecoration.copyWith(
                          hintText: 'Email',
                          hintStyle: setTextStyle(16, FontWeight.w500,
                              Colors.black.withOpacity(0.5)),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 15, right: 25),
                            child: Image.asset('assets/icons/email.png'),
                          ),
                          prefixIconConstraints: const BoxConstraints(
                            maxHeight: 16,
                            // maxWidth: 60
                          )),
                      controller: emailController,
                      validator: (email) {
                        if (email!.isEmpty) return 'Email can not be empty';
                        return RegExp(
                                    r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                .hasMatch(email)
                            ? null
                            : "Please enter a valid email";
                      },
                      style: setTextStyle(14.0, FontWeight.w400),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    TextFormField(
                      controller: passwordController,
                      cursorColor: Colors.black,
                      textAlignVertical: TextAlignVertical.center,
                      obscureText: !showPassword,
                      decoration: textInputDecoration.copyWith(
                        hintText: showPassword ? 'Password' : '********',
                        hintStyle: setTextStyle(
                            16, FontWeight.w500, Colors.black.withOpacity(0.5)),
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
                              showPassword = !showPassword;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(left: 15, right: 20),
                            child: showPassword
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
                    const SizedBox(
                      height: 5,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          nextScreen(context, const ForgotPasswordScreen());
                        },
                        child: Text(
                          'Forgot Password?',
                          style: setTextStyle(14, FontWeight.w400),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    yellowRoundedButton(loginValidation, 'Log In'),
                    // const SizedBox(
                    //   height: 25,
                    // ),
                    // Text(
                    //   'OR',
                    //   style: setTextStyle(20, FontWeight.w600),
                    // ),
                    // const SizedBox(
                    //   height: 18,
                    // ),
                    // GestureDetector(
                    //     onTap: () {
                    //       nextScreenReplacement(
                    //           context, const RegisterScreen());
                    //     },
                    //     child: Text(
                    //       'Registration',
                    //       style: setTextStyle(20, FontWeight.w300,
                    //           Colors.black.withOpacity(0.58)),
                    //     )),
                  ],
                ),
              ),
              SizedBox(
                height: gapHeight,
              ),
              // const Expanded(child: SizedBox()),
              socialMediaAuth(context)
            ],
          ),
        ),
      ),
    );
  }

  getHeight() {
    final widgetHeight = _containerKey.currentContext?.size?.height;
    final screenHeight = MediaQuery.of(context).size.height;
    if (widgetHeight! < screenHeight) {
      setState(() {
        gapHeight = screenHeight - widgetHeight - 20;
      });
    }
  }

  loginValidation() {
    if (_formKey.currentState!.validate()) {
      login(context, emailController.text, passwordController.text);
    }
  }
}
