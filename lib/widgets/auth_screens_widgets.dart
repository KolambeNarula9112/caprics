import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

logoAndTitle(text) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const SizedBox(
        height: 35,
      ),
      Container(
        alignment: Alignment.center,
        height: 130,
        child: Image.asset('assets/logo.png'),
      ),
      const Flexible(
        child: SizedBox(
          height: 20,
        ),
      ),
      Text(
        text,
        style: setTextStyle(35, FontWeight.w700),
      )
    ],
  );
}

socialMediaAuth(context) {
  return Stack(
    children: [
      Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/authBottomWidgetBG.png'),
                fit: BoxFit.fill)),
        child: Column(
          children: [
            const SizedBox(
              height: 40,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const Flexible(
                    child: SizedBox(
                  width: 50,
                )),
                // InkWell(
                //   borderRadius: BorderRadius.circular(10),
                //   onTap: (){
                //   },
                //   child: Container(
                //       height: 45,
                //       width: 45,
                //       decoration: BoxDecoration(
                //           color: Colors.white,
                //           shape: BoxShape.circle,
                //           boxShadow: [
                //             BoxShadow(
                //                 color: Colors.grey.withOpacity(0.2),
                //                 blurRadius: 1,
                //                 spreadRadius: 1,
                //                 offset: const Offset(2, 2)
                //             )
                //           ]),
                //       child: Padding(
                //         padding: const EdgeInsets.all(8.0),
                //         child: Image.asset('assets/icons/google.png',),
                //       )/*Image.asset('assets/apple.png')*/),
                // ),
                // InkWell(
                //   borderRadius: BorderRadius.circular(10),
                //   onTap: (){

                //   },
                //   child: Container(
                //       height: 45,
                //       width: 45,
                //       decoration: BoxDecoration(
                //           color: Colors.white,
                //           shape: BoxShape.circle,
                //           boxShadow: [
                //             BoxShadow(
                //                 color: Colors.grey.withOpacity(0.2),
                //                 blurRadius: 1,
                //                 spreadRadius: 1,
                //                 offset: const Offset(2, 2))
                //           ]),
                //       child: Padding(
                //         padding: const EdgeInsets.all(8.0),
                //         child: Image.asset('assets/icons/facebook.png',),
                //       )),
                // ),
                // InkWell(
                //   borderRadius: BorderRadius.circular(10),
                //   onTap: (){

                //   },
                //   child: Container(
                //       height: 45,
                //       width: 45,
                //       decoration: BoxDecoration(
                //           color: Colors.white,
                //           shape: BoxShape.circle,
                //           boxShadow: [
                //             BoxShadow(
                //                 color: Colors.grey.withOpacity(0.2),
                //                 blurRadius: 1,
                //                 spreadRadius: 1,
                //                 offset: const Offset(2, 2))
                //           ]),
                //       child: Padding(
                //         padding: const EdgeInsets.all(8.0),
                //         child: Image.asset('assets/icons/phone.png',),
                //       )),
                // ),
                const Flexible(
                    child: SizedBox(
                  width: 50,
                )),
              ],
            ),
            const SizedBox(
              height: 35,
            ),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  text: 'By continuing you agree to our ',
                  style: setTextStyle(
                      16, FontWeight.w400, Colors.black.withOpacity(0.8)),
                  children: [
                    TextSpan(
                      text: 'Terms of Service and Privacy Policy',
                      style: setTextStyle(
                          16, FontWeight.w600, Colors.black.withOpacity(0.8)),
                    )
                  ]),
            ),
            const SizedBox(
              height: 12,
            )
          ],
        ),
      ),
      Positioned(
          left: 11,
          top: 21,
          // bottom: 5,
          child: SizedBox(
              // height: 85,
              width: MediaQuery.of(context).size.width * 0.21,
              child: Image.asset('assets/blur.png')))
    ],
  );
}
