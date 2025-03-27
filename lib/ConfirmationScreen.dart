// ignore_for_file: depend_on_referenced_packages

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:lets_roof/HomeScreen.dart';
import 'package:lets_roof/Services/servicesScreen.dart';
import 'package:lets_roof/routing/routes.dart';
import 'main.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:external_app_launcher/external_app_launcher.dart';
import 'package:launch_review/launch_review.dart';

class ConfirmationScreen extends StatefulWidget {
  const ConfirmationScreen({Key? key}) : super(key: key);

  @override
  State<ConfirmationScreen> createState() => _ConfirmationScreenState();
}

class _ConfirmationScreenState extends State<ConfirmationScreen> {
  Future<void> launchURL() async {
    final uri = Uri.parse("https://www.letsroofusa.com/");
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> chromeContinue() async {
    final uri = Uri.parse("https://www.office.com/");
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> sharepointOpen() async {
    bool isInstalled = await LaunchApp.isAppInstalled(
        androidPackageName: 'com.microsoft.sharepoint');
    if (isInstalled != false) {
      LaunchApp.openApp(androidPackageName: "com.microsoft.sharepoint");
    } else {
      LaunchReview.launch(androidAppId: "com.microsoft.sharepoint");
    }
  }

  showRedirectionSheet() {
    showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (BuildContext context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: GestureDetector(
            onTap: () {
              FocusScopeNode currentFocus = FocusScope.of(context);
              if (!currentFocus.hasPrimaryFocus) {
                currentFocus.unfocus();
              }
            },
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF0F1A1C),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              width: 100 * SizeConfig.blockSizeHorizontal,
              height: 35 * SizeConfig.blockSizeVertical,
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Padding(
                padding: EdgeInsets.only(
                  left: 5 * SizeConfig.blockSizeHorizontal,
                  right: 5 * SizeConfig.blockSizeHorizontal,
                  top: 3 * SizeConfig.blockSizeVertical,
                  bottom: 1 * SizeConfig.blockSizeVertical,
                ),
                child: SingleChildScrollView(
                  physics: const ScrollPhysics(),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 100 * SizeConfig.blockSizeHorizontal,
                        height: 7 * SizeConfig.blockSizeVertical,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Open this app in...",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 2.3 * SizeConfig.blockSizeVertical,
                                fontFamily: 'fontHeading',
                                color: Colors.white,
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 100 * SizeConfig.blockSizeHorizontal,
                        height: 10 * SizeConfig.blockSizeVertical,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 15 * SizeConfig.blockSizeHorizontal,
                              height: 8 * SizeConfig.blockSizeVertical,
                              child: const Image(
                                  image: AssetImage("assets/sharepoint.png"),
                                  fit: BoxFit.contain),
                            ),
                            SizedBox(width: 2 * SizeConfig.blockSizeHorizontal),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "SharePoint App",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  fontSize: 2 * SizeConfig.blockSizeVertical,
                                  fontFamily: 'fontHeading',
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: TextButton(
                                style: ButtonStyle(
                                  foregroundColor:
                                      MaterialStateProperty.all<Color>(
                                          Colors.white),
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(
                                          const Color(0XFF37C6D0)),
                                  shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(32),
                                    ),
                                  ),
                                ),
                                onPressed: () {
                                  sharepointOpen();
                                },
                                child: Text(
                                  "Open",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'fontHeading',
                                    fontSize: 2 * SizeConfig.blockSizeVertical,
                                    color: const Color(0xFF282828),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 100 * SizeConfig.blockSizeHorizontal,
                        height: 10 * SizeConfig.blockSizeVertical,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 15 * SizeConfig.blockSizeHorizontal,
                              height: 8 * SizeConfig.blockSizeVertical,
                              child: const Image(
                                  image: AssetImage("assets/browser.png"),
                                  fit: BoxFit.contain),
                            ),
                            SizedBox(width: 2 * SizeConfig.blockSizeHorizontal),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "Chrome",
                                textAlign: TextAlign.start,
                                style: TextStyle(
                                  fontSize: 2 * SizeConfig.blockSizeVertical,
                                  fontFamily: 'fontHeading',
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: TextButton(
                                style: ButtonStyle(
                                  foregroundColor:
                                      MaterialStateProperty.all<Color>(
                                          Colors.white),
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(
                                          const Color(0XFF2B3031)),
                                  shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(32),
                                    ),
                                  ),
                                ),
                                onPressed: () {
                                  chromeContinue();
                                },
                                child: Text(
                                  "Continue",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'fontHeading',
                                    fontSize: 2 * SizeConfig.blockSizeVertical,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Container(
          width: 100 * SizeConfig.blockSizeHorizontal,
          padding: EdgeInsets.symmetric(
              horizontal: 5 * SizeConfig.blockSizeHorizontal),
          child: SingleChildScrollView(
            physics: const ScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 100 * SizeConfig.blockSizeHorizontal,
                  height: 15 * SizeConfig.blockSizeVertical,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.black,
                          size: 4 * SizeConfig.blockSizeVertical,
                        ),
                      ),
                      SizedBox(width: 10 * SizeConfig.blockSizeHorizontal),
                      Container(
                        margin:
                            EdgeInsets.all(4 * SizeConfig.blockSizeVertical),
                        child: const Image(
                          image: AssetImage("assets/logo.png"),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 100 * SizeConfig.blockSizeHorizontal,
                  height: 30 * SizeConfig.blockSizeVertical,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin:
                            EdgeInsets.all(4 * SizeConfig.blockSizeVertical),
                        child: const Image(
                          image: AssetImage("assets/check.png"),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 100 * SizeConfig.blockSizeHorizontal,
                  height: 15 * SizeConfig.blockSizeVertical,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2 * SizeConfig.blockSizeHorizontal),
                        child: Text(
                          "Your message \nwas sent!",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'fontHeading',
                            fontSize: 5 * SizeConfig.blockSizeVertical,
                            color: const Color(0xFF282828),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: 100 * SizeConfig.blockSizeHorizontal,
                  height: 10 * SizeConfig.blockSizeVertical,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: 3 * SizeConfig.blockSizeHorizontal),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            "A member of our team will review and be in touch with you shortly.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'fontRegular',
                              fontSize: 2.4 * SizeConfig.blockSizeVertical,
                              color: const Color(0xFF4A4A4A),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: 100 * SizeConfig.blockSizeHorizontal,
                  height: 10 * SizeConfig.blockSizeVertical,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: 90 * SizeConfig.blockSizeHorizontal,
                        height: 8 * SizeConfig.blockSizeVertical,
                        child: TextButton(
                          style: ButtonStyle(
                            foregroundColor:
                                MaterialStateProperty.all<Color>(Colors.white),
                            backgroundColor: MaterialStateProperty.all<Color>(
                                const Color(0XFFFDBF33)),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          onPressed: () {
                            launchURL();
                          },
                          child: Text(
                            "Visit Let's Roof HomePage",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'fontHeading',
                              fontSize: 2.4 * SizeConfig.blockSizeVertical,
                              color: const Color(0xFF282828),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: 100 * SizeConfig.blockSizeHorizontal,
                  height: 10 * SizeConfig.blockSizeVertical,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: 90 * SizeConfig.blockSizeHorizontal,
                        height: 8 * SizeConfig.blockSizeVertical,
                        child: TextButton(
                          style: ButtonStyle(
                            foregroundColor:
                                MaterialStateProperty.all<Color>(Colors.white),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                side: const BorderSide(
                                    width: 2, color: Color(0XFFFDBF33)),
                              ),
                            ),
                          ),
                          onPressed: () {
                            showRedirectionSheet();
                          },
                          child: Text(
                            "Go to Portal Login",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'fontHeading',
                              fontSize: 2.4 * SizeConfig.blockSizeVertical,
                              color: const Color(0xFF282828),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(
                  width: 100 * SizeConfig.blockSizeHorizontal,
                  height: 10 * SizeConfig.blockSizeVertical,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
