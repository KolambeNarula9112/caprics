import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/digitalLibrary/digital_library.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

digitalLibraryBottomSheet(context) async {
  PackageInfo packageInfo = await PackageInfo.fromPlatform();
  return showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.white,
      barrierColor: Colors.black.withOpacity(.50),
      context: context,
      builder: (context) => StatefulBuilder(builder: (context, setState) {
            return Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: -35,
                  right: 15,
                  child: InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.close,
                        size: 35,
                        color: Colors.white,
                      )),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (Constants.prod) const SizedBox(height: 20),
                      // if (!Constants.prod)
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: InkWell(
                            onTap: () {
                              nextScreenReplacement(
                                  context, const DigitalLibrary());
                            },
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/icons/document.png',
                                  height: 30,
                                  width: 30,
                                ),
                                const SizedBox(
                                  width: 15,
                                ),
                                Text(
                                  'Digi Lab',
                                  style: setTextStyle(
                                    16,
                                    FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: InkWell(
                          onTap: () {
                            Constants.singOut(context);
                          },
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/icons/logout_icon.png',
                                height: 30,
                                width: 30,
                              ),
                              const SizedBox(
                                width: 15,
                              ),
                              Text(
                                'Logout',
                                style: setTextStyle(
                                  16,
                                  FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * .20,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        child: InkWell(
                          onTap: () {
                            Constants.singOut(context);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/logo.png',
                                height: 35,
                                width: 35,
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Text(
                                'CAPRICS LEARNING LAB',
                                style: setTextStyle(
                                    16, FontWeight.w600, appColorYellow),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Text(
                        'v ${packageInfo.version}',
                        style: setTextStyle(
                          12,
                          FontWeight.w500,
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      )
                    ],
                  ),
                ),
              ],
            );
          }));
}
