// ignore_for_file: depend_on_referenced_packages

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:lets_roof/APIs/APIMethods.dart';
import 'package:lets_roof/main.dart';
import 'package:get/get.dart';
import 'package:lets_roof/routing/routes.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'APIs/WarrantyClaim.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController commentController = TextEditingController();
  final API _api = API();
  bool disableBtn = true;
  bool nameNotEmpty = false;
  bool emailNotEmpty = false;
  bool emailValidator = true;
  bool phoneNotEmpty = false;
  bool commentNotEmpty = false;
  String name = "";
  String email = "";
  String phoneNumber = "";
  String comments = "";

  @override
  void initState() {
    setState(() {
      disableBtn = true;
      nameNotEmpty = false;
      emailNotEmpty = false;
      phoneNotEmpty = false;
      commentNotEmpty = false;
      emailValidator = true;
      name = "";
      email = "";
      phoneNumber = "";
      comments = "";
    });
    //name controller
    nameController.addListener(() {
      setState(() {});
      if (nameController.text.isEmpty) {
        setState(() {
          nameNotEmpty = false;
        });
      } else if (nameController.text.isNotEmpty) {
        setState(() {
          nameNotEmpty = true;
        });
      }
      if (nameNotEmpty &&
          emailNotEmpty &&
          phoneNotEmpty &&
          commentNotEmpty &&
          emailValidator) {
        setState(() {
          disableBtn = false;
        });
      } else {
        setState(() {
          disableBtn = true;
        });
      }
    });
    //email controller
    emailController.addListener(() {
      setState(() {});
      if (emailController.text.isEmpty) {
        setState(() {
          emailNotEmpty = false;
          emailValidator = true;
        });
      } else if (emailController.text.isNotEmpty) {
        setState(() {
          emailNotEmpty = true;
        });
        final bool emailValid = RegExp(
                r"[A-Za-z0-9._%+-]{3,}@[a-zA-Z]{3,30}([.][a-zA-Z]{2,}|[.][a-zA-Z]{2,}[.][a-zA-Z]{2,})")
            .hasMatch(emailController.text);
        if (emailValid) {
          setState(() {
            emailValidator = true;
          });
        } else {
          setState(() {
            emailValidator = false;
          });
        }
      }
      if (nameNotEmpty &&
          emailNotEmpty &&
          phoneNotEmpty &&
          commentNotEmpty &&
          emailValidator) {
        setState(() {
          disableBtn = false;
        });
      } else {
        setState(() {
          disableBtn = true;
        });
      }
    });
    //phone controller
    phoneController.addListener(() {
      setState(() {});
      if (phoneController.text.isEmpty) {
        setState(() {
          phoneNotEmpty = false;
        });
      } else if (phoneController.text.isNotEmpty) {
        setState(() {
          phoneNotEmpty = true;
        });
      }
      if (nameNotEmpty &&
          emailNotEmpty &&
          phoneNotEmpty &&
          commentNotEmpty &&
          emailValidator) {
        setState(() {
          disableBtn = false;
        });
      } else {
        setState(() {
          disableBtn = true;
        });
      }
    });
    //comment controller
    commentController.addListener(() {
      setState(() {});
      if (commentController.text.isEmpty) {
        setState(() {
          commentNotEmpty = false;
        });
      } else if (commentController.text.isNotEmpty) {
        setState(() {
          commentNotEmpty = true;
        });
      }
      if (nameNotEmpty &&
          emailNotEmpty &&
          phoneNotEmpty &&
          commentNotEmpty &&
          emailValidator) {
        setState(() {
          disableBtn = false;
        });
      } else {
        setState(() {
          disableBtn = true;
        });
      }
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null) {
        flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              importance: Importance.max,
              priority: Priority.high,
              channelDescription: channel.description,
              playSound: true,
              color: const Color(0XFFfdbf33),
              icon: '@mipmap/ic_notification',
            ),
          ),
        );
      }
    });

    // FirebaseMessaging.onMessageOpenedApp.listen(
    //   (RemoteMessage message) {
    //     RemoteNotification? notification = message.notification;
    //     AndroidNotification? android = message.notification?.android;
    //     if (notification != null && android != null) {
    //       showDialog(
    //         context: context,
    //         builder: (_) {
    //           return AlertDialog(
    //             title: Text(notification.title!),
    //             content: SingleChildScrollView(
    //               child: Column(
    //                 crossAxisAlignment: CrossAxisAlignment.start,
    //                 children: [Text(notification.body!)],
    //               ),
    //             ),
    //           );
    //         },
    //       );
    //     }
    //   },
    // );
    super.initState();
  }

  Future<void> makePhoneCall() async {
    try {
      final Uri launchUri = Uri(scheme: 'tel', path: '1-833-538-7766');
      await launchUrl(launchUri);
    } catch (err) {
      throw 'Could not launch $err';
    }
  }

  bottomSheet() {
    showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (BuildContext context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return GestureDetector(
              onTap: () {
                FocusScopeNode currentFocus = FocusScope.of(context);
                if (!currentFocus.hasPrimaryFocus) {
                  currentFocus.unfocus();
                }
              },
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                width: 100 * SizeConfig.blockSizeHorizontal,
                height: 75 * SizeConfig.blockSizeVertical,
                padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 5 * SizeConfig.blockSizeHorizontal,
                    vertical: 2.5 * SizeConfig.blockSizeVertical,
                  ),
                  child: SingleChildScrollView(
                    physics: const ScrollPhysics(),
                    child: GestureDetector(
                      onTap: () {
                        FocusScopeNode currentFocus = FocusScope.of(context);
                        if (!currentFocus.hasPrimaryFocus) {
                          currentFocus.unfocus();
                        }
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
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
                                          MaterialStateProperty.all<Color>(
                                              Colors.white),
                                      shape: MaterialStateProperty.all<
                                          RoundedRectangleBorder>(
                                        RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          side: const BorderSide(
                                              width: 2,
                                              color: Color(0XFFFDBF33)),
                                        ),
                                      ),
                                    ),
                                    onPressed: () {
                                      makePhoneCall();
                                    },
                                    child: Text(
                                      "Call 833-LETSROOF",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize:
                                            2.4 * SizeConfig.blockSizeVertical,
                                        fontFamily: 'fontHeading',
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
                                Text(
                                  "Fill Out Form",
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                    fontSize:
                                        3.5 * SizeConfig.blockSizeVertical,
                                    fontFamily: "fontHeading",
                                    color: const Color(0xFF181f36),
                                  ),
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 100 * SizeConfig.blockSizeHorizontal,
                            height: 10 * SizeConfig.blockSizeVertical,
                            child: TextField(
                              controller: nameController,
                              onChanged: (nameText) {
                                setState(() {
                                  disableBtn;
                                  name = nameText;
                                });
                              },
                              style: TextStyle(
                                color: const Color(0xFF4A4A4A),
                                fontSize: 2 * SizeConfig.blockSizeVertical,
                                fontFamily: 'fontRegular',
                              ),
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    width: 2,
                                    color: Color(0xFF9B8DC1),
                                  ),
                                ),
                                labelText: "Name",
                                labelStyle: TextStyle(
                                  color: const Color(0xFF4A4A4A),
                                  fontSize: 2 * SizeConfig.blockSizeVertical,
                                  fontFamily: 'fontRegular',
                                ),
                                floatingLabelStyle: TextStyle(
                                  color: const Color(0xFF9B8DC1),
                                  fontSize: 2.4 * SizeConfig.blockSizeVertical,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    width: 1.5,
                                    color: Color(0xFF616161),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 100 * SizeConfig.blockSizeHorizontal,
                            height: emailValidator
                                ? 10 * SizeConfig.blockSizeVertical
                                : 8 * SizeConfig.blockSizeVertical,
                            child: TextField(
                              controller: emailController,
                              onChanged: (emailText) {
                                setState(() {
                                  disableBtn;
                                  email = emailText;
                                });
                              },
                              style: TextStyle(
                                color: const Color(0xFF4A4A4A),
                                fontSize: 2 * SizeConfig.blockSizeVertical,
                                fontFamily: 'fontRegular',
                              ),
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    width: 2,
                                    color: Color(0xFF9B8DC1),
                                  ),
                                ),
                                labelText: "Email",
                                labelStyle: TextStyle(
                                  color: const Color(0xFF4A4A4A),
                                  fontSize: 2 * SizeConfig.blockSizeVertical,
                                  fontFamily: 'fontRegular',
                                ),
                                floatingLabelStyle: TextStyle(
                                  color: const Color(0xFF9B8DC1),
                                  fontSize: 2.4 * SizeConfig.blockSizeVertical,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    width: 1.5,
                                    color: Color(0xFF616161),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          emailValidator
                              ? const SizedBox()
                              : SizedBox(
                                  width: 100 * SizeConfig.blockSizeHorizontal,
                                  height: 5 * SizeConfig.blockSizeVertical,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          "Please provide a valid email address",
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontSize: 1.5 *
                                                SizeConfig.blockSizeVertical,
                                            fontFamily: "fontRegular",
                                            fontStyle: FontStyle.italic,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                          SizedBox(
                            width: 100 * SizeConfig.blockSizeHorizontal,
                            height: 10 * SizeConfig.blockSizeVertical,
                            child: TextField(
                              keyboardType: TextInputType.phone,
                              controller: phoneController,
                              onChanged: (phoneText) {
                                setState(() {
                                  disableBtn;
                                  phoneNumber = phoneText;
                                });
                              },
                              style: TextStyle(
                                color: const Color(0xFF4A4A4A),
                                fontSize: 2 * SizeConfig.blockSizeVertical,
                                fontFamily: 'fontRegular',
                              ),
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    width: 2,
                                    color: Color(0xFF9B8DC1),
                                  ),
                                ),
                                labelText: "Phone",
                                labelStyle: TextStyle(
                                  color: const Color(0xFF4A4A4A),
                                  fontSize: 2 * SizeConfig.blockSizeVertical,
                                  fontFamily: 'fontRegular',
                                ),
                                floatingLabelStyle: TextStyle(
                                  color: const Color(0xFF9B8DC1),
                                  fontSize: 2.4 * SizeConfig.blockSizeVertical,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    width: 1.5,
                                    color: Color(0xFF616161),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 100 * SizeConfig.blockSizeHorizontal,
                            height: 10 * SizeConfig.blockSizeVertical,
                            child: TextField(
                              controller: commentController,
                              onChanged: (commentText) {
                                setState(() {
                                  disableBtn;
                                  comments = commentText;
                                });
                              },
                              style: TextStyle(
                                color: const Color(0xFF4A4A4A),
                                fontSize: 2 * SizeConfig.blockSizeVertical,
                                fontFamily: 'fontRegular',
                              ),
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    width: 2,
                                    color: Color(0xFF9B8DC1),
                                  ),
                                ),
                                labelText: "Comments",
                                labelStyle: TextStyle(
                                  color: const Color(0xFF4A4A4A),
                                  fontSize: 2 * SizeConfig.blockSizeVertical,
                                  fontFamily: 'fontRegular',
                                ),
                                floatingLabelStyle: TextStyle(
                                  color: const Color(0xFF9B8DC1),
                                  fontSize: 2.4 * SizeConfig.blockSizeVertical,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    width: 1.5,
                                    color: Color(0xFF616161),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 100 * SizeConfig.blockSizeHorizontal,
                            height: 10 * SizeConfig.blockSizeVertical,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 90 * SizeConfig.blockSizeHorizontal,
                                  height: 8 * SizeConfig.blockSizeVertical,
                                  child: disableBtn
                                      ? Opacity(
                                          opacity: 0.5,
                                          child: TextButton(
                                            style: ButtonStyle(
                                              foregroundColor:
                                                  MaterialStateProperty.all<
                                                      Color>(Colors.white),
                                              backgroundColor:
                                                  MaterialStateProperty.all<
                                                          Color>(
                                                      const Color(0XFFFDBF33)),
                                              shape: MaterialStateProperty.all<
                                                  RoundedRectangleBorder>(
                                                RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                              ),
                                            ),
                                            onPressed: () {},
                                            child: Text(
                                              "Submit",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 2.4 *
                                                    SizeConfig
                                                        .blockSizeVertical,
                                                fontFamily: 'fontHeading',
                                                color: const Color(0xFF282828),
                                              ),
                                            ),
                                          ),
                                        )
                                      : TextButton(
                                          style: ButtonStyle(
                                            foregroundColor:
                                                MaterialStateProperty.all<
                                                    Color>(Colors.white),
                                            backgroundColor:
                                                MaterialStateProperty.all<
                                                        Color>(
                                                    const Color(0XFFFDBF33)),
                                            shape: MaterialStateProperty.all<
                                                RoundedRectangleBorder>(
                                              RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                            ),
                                          ),
                                          onPressed: () {
                                            FocusScopeNode currentFocus =
                                                FocusScope.of(context);
                                            if (!currentFocus.hasPrimaryFocus) {
                                              currentFocus.unfocus();
                                            }
                                            postWarrantyClaim();
                                          },
                                          child: Text(
                                            "Submit",
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: 2.4 *
                                                  SizeConfig.blockSizeVertical,
                                              fontFamily: 'fontHeading',
                                              color: const Color(0xFF282828),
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
          }),
        );
      },
    );
  }

  postWarrantyClaim() async {
    var size = MediaQuery.of(context).size;
    EasyLoading.instance
      ..loadingStyle = EasyLoadingStyle.custom
      ..indicatorSize = size.height * 0.1
      ..backgroundColor = Colors.transparent
      ..textColor = Colors.amberAccent
      ..indicatorColor = const Color(0XFFFDBF33)
      ..userInteractions = false
      ..dismissOnTap = false
      ..boxShadow = <BoxShadow>[]
      ..indicatorType = EasyLoadingIndicatorType.circle;
    EasyLoading.show();
    Map<String, dynamic> postData = {
      "name": name,
      "email": email,
      "phone": phoneNumber,
      "comments": comments,
    };
    var user = jsonEncode(WarrantyClaim.fromJson(postData));
    try {
      await _api.post("saveWarrantyClaim", user).then((value) async {
        EasyLoading.dismiss();
        if (value['success'] == true) {
          EasyLoading.dismiss();
          Navigator.pop(context);
          Get.toNamed(Routes.confirmationScreen);
          nameController.text = "";
          emailController.text = "";
          phoneController.text = "";
          commentController.text = "";
          name = "";
          email = "";
          phoneNumber = "";
          comments = "";
        }
      });
    } on SocketException {
      EasyLoading.dismiss();
      debugPrint("Please connect to internet");
    }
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
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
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
                  height: 25 * SizeConfig.blockSizeVertical,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin:
                            EdgeInsets.all(2 * SizeConfig.blockSizeVertical),
                        child: const Image(
                          image: AssetImage("assets/helmet.png"),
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
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2 * SizeConfig.blockSizeHorizontal),
                        child: Text(
                          "Is this a \nWarranty Claim?",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'fontHeading',
                            fontSize: 4.5 * SizeConfig.blockSizeVertical,
                            color: const Color(0xFF282828),
                          ),
                        ),
                      )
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
                      Flexible(
                        child: Text(
                          "Issue with your Let's Roof or Manufacturer warranted roof? Click below or call to let us know right away.",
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
                SizedBox(
                  width: 100 * SizeConfig.blockSizeHorizontal,
                  height: 10 * SizeConfig.blockSizeVertical,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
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
                            bottomSheet();
                          },
                          child: Text(
                            "Yes",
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
                    crossAxisAlignment: CrossAxisAlignment.center,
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
                            Get.toNamed(Routes.serviceScreen);
                          },
                          child: Text(
                            "No",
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
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Flexible(
                          child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  "If you would like to contact via call, you may do so through: ",
                              style: TextStyle(
                                fontFamily: 'fontRegular',
                                fontSize: 2 * SizeConfig.blockSizeVertical,
                                color: const Color(0xFF4A4A4A),
                              ),
                            ),
                            TextSpan(
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  makePhoneCall();
                                },
                              text: "833-LETSROOF",
                              style: TextStyle(
                                fontFamily: 'fontRegular',
                                decoration: TextDecoration.underline,
                                fontSize: 2 * SizeConfig.blockSizeVertical,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF326DA0),
                              ),
                            ),
                          ],
                        ),
                      ))
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
