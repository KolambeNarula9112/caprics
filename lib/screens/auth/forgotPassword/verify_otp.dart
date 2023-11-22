import 'package:caprics/screens/auth/forgotPassword/create_new_password.dart';
import 'package:caprics/widgets/auth_screens_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';
import 'dart:ui';
import 'dart:async';

class VerifyOtp extends StatefulWidget {
  const VerifyOtp({super.key});

  @override
  State<VerifyOtp> createState() => _VerifyOtpState();
}

class _VerifyOtpState extends State<VerifyOtp> {
  OtpFieldController otpController = OtpFieldController();
  int duration = 60;
  Timer? countdownTimer;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    startTimer();
  }

  void startTimer() {
    const oneSec = Duration(seconds: 1);
    countdownTimer = Timer.periodic(
      oneSec,
          (Timer timer) {
        if (duration == 0) {
          setState(() {
            timer.cancel();
          });
        } else {
          setState(() {
            duration--;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 44),
            child: Column(
              children: [
                logoAndTitle('Verify OTP'),
                const SizedBox(height: 10,),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                      text: 'Enter the Verification code we just sent you on your ',
                      style: setTextStyle(16, FontWeight.w400),
                      children:[
                        TextSpan(
                          text: 'email address',
                          style: setTextStyle(16, FontWeight.w700),
                        )
                      ]
                  ),
                ),
                const SizedBox(height: 40,),
                OTPTextField(
                  controller: otpController,
                  length: 4,
                  width: 270, //MediaQuery.of(context).size.width,
                  textFieldAlignment: MainAxisAlignment.spaceAround,
                  fieldWidth: 45,
                  otpFieldStyle: OtpFieldStyle(
                      focusBorderColor: const Color.fromRGBO(26, 35, 47, 0.1),
                      enabledBorderColor: const Color.fromRGBO(26, 35, 47, 0.1),
                      errorBorderColor: const Color.fromRGBO(26, 35, 47, 0.1)
                  ),
                  fieldStyle: FieldStyle.box,
                  outlineBorderRadius: 20,
                  contentPadding: const EdgeInsets.symmetric(vertical: 20),
                  style: const TextStyle(fontSize: 15),
                  onChanged: (pin) {
                    setState(() {

                    });
                    //debugPrint("Changed: $pin //// ${otpController.toString().characters} <>$otp<>");
                  },
                  onCompleted: (pin) {
                  },
                ),
                const SizedBox(height: 40,),
                yellowRoundedButton(verifyOtp, 'Verify'),
                const SizedBox(height: 20,),
                duration==0?
                GestureDetector(
                    onTap: () {
                      setState(() {
                        countdownTimer?.cancel();
                        duration= 60;
                        startTimer();
                        otpController.clear();
                      });
                    },
                    child: Text('Resend OTP', style: setTextStyle(15.0, FontWeight.w400),)
                ):
                Text(
                  'Resend otp in ${duration <10 ? '0$duration': '$duration'}',
                  style: setTextStyle(15.0, FontWeight.w400),
                ),
              ],
            ),
          ),
        ),

      ),
    );
  }

  verifyOtp() {
    nextScreenReplacement(context, const CreateNewPassword());
  }
}
