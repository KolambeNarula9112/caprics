import 'package:caprics/screens/auth/forgotPassword/verify_otp.dart';
import 'package:caprics/widgets/auth_screens_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:caprics/widgets/textWidgets/intro_welcome_text.dart';
import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              logoAndTitle('Forgot Password'),
              const SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 38),
                child: Column(
                  children: [
                    TextFormField(
                      cursorColor: Colors.black,
                      textAlignVertical: TextAlignVertical.center,
                      decoration: textInputDecoration.copyWith(
                          hintText: 'Email or Phone',
                          hintStyle: setTextStyle(16, FontWeight.w400, Colors.black.withOpacity(0.5)),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 15, right: 25),
                            child: Image.asset('assets/icons/email.png'),
                          ),
                          prefixIconConstraints: const BoxConstraints(
                            maxHeight: 16,
                            // maxWidth: 60
                          )
                      ),
                      controller: emailController,
                      validator: (email){
                        if(email!.isEmpty) return 'Email can not be empty';
                        return RegExp(
                            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                            .hasMatch(email)
                            ? null
                            : "Please enter a valid email";
                      },
                      style: setTextStyle(14.0, FontWeight.w400),
                    ),
                    const SizedBox(height: 29,),
                    yellowRoundedButton(sendOtp, 'Send OTP')
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  sendOtp() {
    nextScreen(context, const VerifyOtp());
  }
}
