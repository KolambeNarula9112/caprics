import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/auth/forgotPassword/create_new_password.dart';
import 'package:caprics/screens/auth/forgotPassword/forgot_password_screen.dart';
import 'package:caprics/services/auth/forgotPassword/send_otp.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/auth_screens_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';
import 'dart:async';

class VerifyOtp extends StatefulWidget {
  final String email, errorMsg;
  final bool incorrectOTP;
  const VerifyOtp({required this.email, this.incorrectOTP = false, this.errorMsg = '',super.key});

  @override
  State<VerifyOtp> createState() => _VerifyOtpState();
}

class _VerifyOtpState extends State<VerifyOtp> {
  OtpFieldController otpController = OtpFieldController();
  bool otpValidated = false;
  String otp = '';
  int minutes = 10;
  int seconds = 0;
  int duration = 600;
  Timer? countdownTimer;
  late Future future;

  @override
  void initState() {
    super.initState();
    future = sendOTP(context, widget.email);
    future.then((value) {
      if(value.toString() == 'true'){
        startTimer();
      }
      if(widget.incorrectOTP){
        showSnackbar(context, widget.errorMsg);
      }
    });
  }

  void startTimer() {
    const oneSec = Duration(seconds: 1);
    countdownTimer = Timer.periodic(
      oneSec,
          (Timer timer) {
        if (minutes == 0 && seconds ==0) {
          setState(() {
            timer.cancel();
          });
        } else if(minutes ==0 && seconds!=0){
          setState(() {
            seconds--;
          });
        }
        else {
          setState(() {
            if(seconds >0){
              seconds--;
            }
            else{
              minutes--;
              seconds = 59;
            }
          });
        }
      },
    );
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, ''),
      body: SafeArea(
        child: FutureBuilder(
            future: future,
            builder: (context, snapshot) {
              if(snapshot.hasError) {
                return const ForgotPasswordScreen(otpGenerationFailed: true,);
              }
              else if(!snapshot.hasData) {
                return Center(child: CircularProgressIndicator(color: appColorYellow,),);
              }
              else if(snapshot.hasData) {
                if(snapshot.data.toString() == 'true') {
                  return SingleChildScrollView(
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
                                    text: widget.email,
                                    style: setTextStyle(16, FontWeight.w700),
                                  )
                                ]
                            ),
                          ),
                          const SizedBox(height: 40,),
                          OTPTextField(
                            controller: otpController,
                            length: 6,
                            width: MediaQuery.of(context).size.width,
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
                                if(pin.length!=6){
                                  otpValidated = false;
                                } else {
                                  otpValidated = true;
                                }
                                otp = pin;
                              });
                              //debugPrint("Changed: $pin //// ${otpController.toString().characters} <>$otp<>");
                            },
                            onCompleted: (pin) {
                            },
                          ),
                          const SizedBox(height: 40,),
                          yellowRoundedButton( otpValidated? verifyOtp : null, 'Verify'),
                          const SizedBox(height: 20,),
                          (minutes==0 && seconds == 0)?
                          GestureDetector(
                              onTap: () {
                                setState(() {
                                  countdownTimer?.cancel();
                                  minutes = 10;
                                  seconds = 0;
                                  startTimer();
                                  otpController.clear();
                                });
                              },
                              child: Text('Resend OTP', style: setTextStyle(15.0, FontWeight.w400),)
                          ):
                          Text(
                            'Resend otp in ${minutes<10? '0$minutes': '$minutes'} : ${seconds<10? '0$seconds': '$seconds'}',
                            // '${duration <10 ? '0$duration': '$duration'}',
                            style: setTextStyle(15.0, FontWeight.w400),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                else {
                  return const ForgotPasswordScreen(otpGenerationFailed: true,);                }
              }
              return const SizedBox.shrink();
            }
        )

      ),
    );
  }

  verifyOtp() {
    // verifyOTP(context, widget.email, otp);
    nextScreenReplacement(context, CreateNewPassword(email: widget.email, otp: otp,));
  }
}
