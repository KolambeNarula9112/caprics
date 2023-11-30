import 'package:caprics/widgets/auth_screens_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:caprics/widgets/textWidgets/intro_welcome_text.dart';
import 'package:flutter/material.dart';

class CreateNewPassword extends StatefulWidget {
  const CreateNewPassword({super.key});

  @override
  State<CreateNewPassword> createState() => _CreateNewPasswordState();
}

class _CreateNewPasswordState extends State<CreateNewPassword> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmNewPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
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
                      decoration: textInputDecoration.copyWith(
                          hintText: 'Create New Password',
                          hintStyle: setTextStyle(16, FontWeight.w500, Colors.black.withOpacity(0.5)),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 15, right: 25),
                            child: Image.asset('assets/icons/password.png'),
                          ),
                          prefixIconConstraints: const BoxConstraints(
                            maxHeight: 20,
                          ),
                          suffixIconConstraints: const BoxConstraints(
                            maxHeight: 15,
                          )),

                      validator: (password){
                        return null;
                      },
                      style: setTextStyle(14.0, FontWeight.w400),
                    ),
                    const SizedBox(height: 30,),
                    TextFormField(
                      controller: confirmNewPasswordController,
                      cursorColor: Colors.black,
                      textAlignVertical: TextAlignVertical.center,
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
                          suffixIconConstraints: const BoxConstraints(
                            maxHeight: 15,
                          )),

                      validator: (password){
                        return null;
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
      ),
    );
  }

  createPassword() {

  }
}
