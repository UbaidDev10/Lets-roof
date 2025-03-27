// ignore_for_file: depend_on_referenced_packages, must_be_immutable, prefer_typing_uninitialized_variables

import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lets_roof/APIs/EmergencyRequest.dart';
import 'package:lets_roof/APIs/GeneralRequest.dart';
import 'package:lets_roof/routing/routes.dart';
import '../APIs/APIMethods.dart';
import '../main.dart';
import 'package:get/get.dart';
import 'package:external_app_launcher/external_app_launcher.dart';
import 'package:launch_review/launch_review.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class ServiceScreen extends StatefulWidget {
  const ServiceScreen({Key? key}) : super(key: key);

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController subjectController = TextEditingController();
  TextEditingController serviceController = TextEditingController();
  final API _api = API();
  var selectedRadio = "";
  bool disableBtn = true;
  bool nameNotEmpty = false;
  bool emailNotEmpty = false;
  bool emailValidator = true;
  bool subjectNotEmpty = false;
  bool serviceNotEmpty = false;
  String name = "";
  String email = "";
  String phoneNumber = "";
  String subject = "";
  String service = "";
  bool generalRequestActive = false;
  bool emergencyActive = false;
  List serviceList = [];
  bool noService = false;
  final myFocusNode = FocusNode();
  Object redrawObject = Object();

  @override
  void initState() {
    setState(() {
      disableBtn = true;
      nameNotEmpty = false;
      emailNotEmpty = false;
      subjectNotEmpty = false;
      serviceNotEmpty = false;
      emailValidator = true;
      serviceList = [];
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
      if (nameNotEmpty && emailNotEmpty && subjectNotEmpty && emailValidator) {
        if (serviceNotEmpty) {
          setState(() {
            disableBtn = false;
          });
        }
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
      if (nameNotEmpty && emailNotEmpty && subjectNotEmpty && emailValidator) {
        if (serviceNotEmpty) {
          setState(() {
            disableBtn = false;
          });
        }
      } else {
        setState(() {
          disableBtn = true;
        });
      }
    });
    //subject controller
    subjectController.addListener(() {
      setState(() {});
      if (subjectController.text.isEmpty) {
        setState(() {
          subjectNotEmpty = false;
        });
      } else if (subjectController.text.isNotEmpty) {
        setState(() {
          subjectNotEmpty = true;
        });
      }
      if (nameNotEmpty && emailNotEmpty && subjectNotEmpty && emailValidator) {
        if (serviceNotEmpty) {
          setState(() {
            disableBtn = false;
          });
        }
      } else {
        setState(() {
          disableBtn = true;
        });
      }
    });
    //service controller
    serviceController.addListener(() {
      setState(() {});
      if (serviceController.text.isEmpty) {
        setState(() {
          serviceNotEmpty = false;
        });
      } else if (serviceController.text.isNotEmpty) {
        setState(() {
          serviceNotEmpty = true;
        });
      }
      if (nameNotEmpty && emailNotEmpty && subjectNotEmpty && emailValidator) {
        if (serviceNotEmpty) {
          setState(() {
            disableBtn = false;
          });
        }
      } else {
        setState(() {
          disableBtn = true;
        });
      }
    });
    super.initState();
  }

  getServices(String serviceName) async {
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
    setState(() {
      nameController.text = "";
      emailController.text = "";
      subjectController.text = "";
      serviceController.text = "";
      selectedRadio = "";
      name = "";
      email = "";
      subject = "";
      phoneNumber = "";
      service = "";
    });
    try {
      await _api.get("getServices").then((value) async {
        if (value['success'] == true) {
          for (int i = 0; i < value['data'].length; i++) {
            serviceList.add(value['data'][i]['name']);
          }
          if (serviceList.isEmpty) {
            setState(() {
              noService = true;
            });
          } else {
            setState(() {
              noService = false;
            });
          }
          EasyLoading.dismiss();
          bottomSheet(serviceName);
        }
      });
    } on SocketException {
      debugPrint("Please connect to internet");
      servicesError(serviceName);
      EasyLoading.dismiss();
    }
  }

  servicesError(String serviceName) async {
    return await showDialog<void>(
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              setState(() {});
              return BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                child: AlertDialog(
                  backgroundColor: Colors.white,
                  contentPadding: EdgeInsets.zero,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(16),
                    ),
                    side: BorderSide(color: Colors.black, width: 1.5),
                  ),
                  content: SizedBox(
                    width: 100 * SizeConfig.blockSizeHorizontal,
                    height: 20 * SizeConfig.blockSizeVertical,
                    child: SingleChildScrollView(
                      physics: const ScrollPhysics(),
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          2 * SizeConfig.blockSizeHorizontal,
                          3 * SizeConfig.blockSizeVertical,
                          2 * SizeConfig.blockSizeHorizontal,
                          3 * SizeConfig.blockSizeVertical,
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Text(
                                    "Failed to fetch services, please retry",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize:
                                          2.3 * SizeConfig.blockSizeVertical,
                                      fontFamily: 'fontRegular',
                                      fontWeight: FontWeight.w400,
                                      color: const Color(0xFF282828),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 3 * SizeConfig.blockSizeVertical,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 30 * SizeConfig.blockSizeHorizontal,
                                  height: 5 * SizeConfig.blockSizeVertical,
                                  child: TextButton(
                                    style: ButtonStyle(
                                      foregroundColor:
                                          MaterialStateProperty.all<Color>(
                                              Colors.white),
                                      backgroundColor:
                                          MaterialStateProperty.all<Color>(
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
                                      Navigator.pop(context);
                                      getServices(serviceName);
                                    },
                                    child: Text(
                                      "Retry",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize:
                                            2.4 * SizeConfig.blockSizeVertical,
                                        fontFamily: 'fontHeading',
                                        color: const Color(0xFF282828),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        });
  }

  Future<bool> exitApp() async {
    return Get.offAllNamed(Routes.homeScreen) as bool;
  }

  Future<void> letsRoofServices() async {
    final uri = Uri.parse("https://www.letsroofusa.com/services/");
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

  Future<void> makePhoneCall() async {
    try {
      final Uri launchUri = Uri(scheme: 'tel', path: '1-833-538-7766');
      await launchUrl(launchUri);
    } catch (err) {
      throw 'Could not launch $err';
    }
  }

  postGeneralRequest() async {
    if (phoneNumber.isEmpty) {
      phoneNumber="N/A";
    }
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
      "subject": subject,
      "service": selectedRadio,
    };
    var user = jsonEncode(GeneralRequest.fromJson(postData));
    try {
      await _api.post("saveGeneralRequest", user).then((value) async {
        EasyLoading.dismiss();
        if (value['success'] == true) {
          EasyLoading.dismiss();
          Navigator.pop(context);
          Get.toNamed(Routes.confirmationScreen);
          nameController.text = "";
          emailController.text = "";
          subjectController.text = "";
          serviceController.text = "";
          selectedRadio = "";
          name = "";
          email = "";
          subject = "";
          phoneNumber = "";
          service = "";
        }
      });
    } on SocketException {
      EasyLoading.dismiss();
      debugPrint("Please connect to internet");
    }
  }

  postEmergencyRequest() async {
    if (phoneNumber.isEmpty) {
      phoneNumber="N/A";
    }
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
      "subject": subject,
      "service": selectedRadio,
    };
    var user = jsonEncode(EmergencyRequest.fromJson(postData));

    try {
      await _api.post("saveEmergencyRequest", user).then((value) async {
        EasyLoading.dismiss();
        if (value['success'] == true) {
          EasyLoading.dismiss();
          Navigator.pop(context);
          Get.toNamed(Routes.confirmationScreen);
          nameController.text = "";
          emailController.text = "";
          subjectController.text = "";
          serviceController.text = "";
          selectedRadio = "";
          name = "";
          email = "";
          subject = "";
          phoneNumber = "";
          service = "";
        }
      });
    } on SocketException {
      EasyLoading.dismiss();
      debugPrint("Please connect to internet");
    }
  }

  bottomSheet(String heading) {
    showModalBottomSheet<dynamic>(
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      context: context,
      builder: (BuildContext context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              setState(() {});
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
                  height: 85 * SizeConfig.blockSizeVertical,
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
                            SizedBox(
                              width: 100 * SizeConfig.blockSizeHorizontal,
                              height: 10 * SizeConfig.blockSizeVertical,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    heading,
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      fontSize:
                                          3.5 * SizeConfig.blockSizeVertical,
                                      fontFamily: 'fontHeading',
                                      color: const Color(0xFF282828),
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
                                  setState(() {});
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
                                      color: Color(0xFF4E81A5),
                                    ),
                                  ),
                                  labelText: "Name",
                                  labelStyle: TextStyle(
                                    color: const Color(0xFF4A4A4A),
                                    fontSize: 2 * SizeConfig.blockSizeVertical,
                                    fontFamily: 'fontRegular',
                                  ),
                                  floatingLabelStyle: TextStyle(
                                    color: const Color(0xFF4E81A5),
                                    fontSize:
                                        2.4 * SizeConfig.blockSizeVertical,
                                    fontFamily: 'fontRegular',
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
                                  setState(() {});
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
                                      color: Color(0xFF4E81A5),
                                    ),
                                  ),
                                  labelText: "Email",
                                  labelStyle: TextStyle(
                                    color: const Color(0xFF4A4A4A),
                                    fontSize: 2 * SizeConfig.blockSizeVertical,
                                    fontFamily: 'fontRegular',
                                  ),
                                  floatingLabelStyle: TextStyle(
                                    color: const Color(0xFF4E81A5),
                                    fontSize:
                                        2.4 * SizeConfig.blockSizeVertical,
                                    fontFamily: 'fontRegular',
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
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
                                controller: subjectController,
                                onChanged: (subjectText) {
                                  setState(() {});
                                  setState(() {
                                    disableBtn;
                                    subject = subjectText;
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
                                      color: Color(0xFF4E81A5),
                                    ),
                                  ),
                                  labelText: "Subject",
                                  labelStyle: TextStyle(
                                    color: const Color(0xFF4A4A4A),
                                    fontSize: 2 * SizeConfig.blockSizeVertical,
                                    fontFamily: 'fontRegular',
                                  ),
                                  floatingLabelStyle: TextStyle(
                                    color: const Color(0xFF4E81A5),
                                    fontSize:
                                        2.4 * SizeConfig.blockSizeVertical,
                                    fontFamily: 'fontRegular',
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
                                focusNode: myFocusNode,
                                keyboardType: TextInputType.phone,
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
                                      color: Color(0xFF4E81A5),
                                    ),
                                  ),
                                  labelText: "Phone (Optional)",
                                  labelStyle: TextStyle(
                                    color: const Color(0xFF4A4A4A),
                                    fontSize: 2 * SizeConfig.blockSizeVertical,
                                    fontFamily: 'fontRegular',
                                  ),
                                  floatingLabelStyle: TextStyle(
                                    color: const Color(0xFF4E81A5),
                                    fontSize:
                                        2.4 * SizeConfig.blockSizeVertical,
                                    fontFamily: 'fontRegular',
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
                              child: GestureDetector(
                                onTap: () {
                                  showDialog<void>(
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (BuildContext context) {
                                      return BackdropFilter(
                                        filter: ImageFilter.blur(
                                            sigmaX: 2, sigmaY: 2),
                                        child: AlertDialog(
                                          backgroundColor: Colors.white,
                                          contentPadding: EdgeInsets.zero,
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(16),
                                            ),
                                            side: BorderSide(
                                                color: Colors.black,
                                                width: 1.5),
                                          ),
                                          content: SizedBox(
                                            width: 100 *
                                                SizeConfig.blockSizeHorizontal,
                                            height: 75 *
                                                SizeConfig.blockSizeVertical,
                                            child: SingleChildScrollView(
                                              physics: const ScrollPhysics(),
                                              child: Padding(
                                                padding: EdgeInsets.fromLTRB(
                                                  2 *
                                                      SizeConfig
                                                          .blockSizeHorizontal,
                                                  1 *
                                                      SizeConfig
                                                          .blockSizeVertical,
                                                  2 *
                                                      SizeConfig
                                                          .blockSizeHorizontal,
                                                  1 *
                                                      SizeConfig
                                                          .blockSizeVertical,
                                                ),
                                                child: noService
                                                    ? SizedBox(
                                                        height: 73 *
                                                            SizeConfig
                                                                .blockSizeVertical,
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Text(
                                                              "No services yet",
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              style: TextStyle(
                                                                fontSize: 3 *
                                                                    SizeConfig
                                                                        .blockSizeVertical,
                                                                fontFamily:
                                                                    'fontHeading',
                                                                color: const Color(
                                                                    0xFF282828),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                                height: 5 *
                                                                    SizeConfig
                                                                        .blockSizeVertical),
                                                            SizedBox(
                                                              width: 30 *
                                                                  SizeConfig
                                                                      .blockSizeHorizontal,
                                                              height: 5 *
                                                                  SizeConfig
                                                                      .blockSizeVertical,
                                                              child: TextButton(
                                                                style:
                                                                    ButtonStyle(
                                                                  foregroundColor:
                                                                      MaterialStateProperty.all<
                                                                              Color>(
                                                                          Colors
                                                                              .white),
                                                                  backgroundColor: MaterialStateProperty.all<
                                                                          Color>(
                                                                      const Color(
                                                                          0XFFFDBF33)),
                                                                  shape: MaterialStateProperty
                                                                      .all<
                                                                          RoundedRectangleBorder>(
                                                                    RoundedRectangleBorder(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              8),
                                                                    ),
                                                                  ),
                                                                ),
                                                                onPressed: () {
                                                                  Navigator.pop(
                                                                      context);
                                                                  Navigator.pop(
                                                                      context);
                                                                },
                                                                child: Text(
                                                                  "Okay",
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize: 2.4 *
                                                                        SizeConfig
                                                                            .blockSizeVertical,
                                                                    fontFamily:
                                                                        'fontHeading',
                                                                    color: const Color(
                                                                        0xFF282828),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      )
                                                    : Column(
                                                        children: [
                                                          ListView.builder(
                                                              physics:
                                                                  const NeverScrollableScrollPhysics(),
                                                              shrinkWrap: true,
                                                              itemCount:
                                                                  serviceList
                                                                      .length,
                                                              itemBuilder:
                                                                  (context,
                                                                      index) {
                                                                return SizedBox(
                                                                  width: 100 *
                                                                      SizeConfig
                                                                          .blockSizeHorizontal,
                                                                  child: Column(
                                                                    children: [
                                                                      RadioListTile(
                                                                        toggleable:
                                                                            true,
                                                                        controlAffinity:
                                                                            ListTileControlAffinity.trailing,
                                                                        title:
                                                                            Text(
                                                                          serviceList[
                                                                              index],
                                                                          style:
                                                                              TextStyle(
                                                                            fontSize:
                                                                                1.8 * SizeConfig.blockSizeVertical,
                                                                            fontFamily:
                                                                                'fontRegular',
                                                                            color:
                                                                                const Color(0xFF4A4A4A),
                                                                          ),
                                                                        ),
                                                                        value: serviceList[
                                                                            index],
                                                                        activeColor:
                                                                            const Color(0xFF4A4A4A),
                                                                        groupValue:
                                                                            selectedRadio,
                                                                        onChanged:
                                                                            (value) {
                                                                          if (value !=
                                                                              null) {
                                                                            setState(() {
                                                                              selectedRadio = value.toString();
                                                                              serviceController.text = selectedRadio;
                                                                            });
                                                                          }
                                                                          Navigator.pop(
                                                                              context);
                                                                        },
                                                                      ),
                                                                      const Padding(
                                                                        padding:
                                                                            EdgeInsets.symmetric(horizontal: 16),
                                                                        child:
                                                                            Divider(
                                                                          color:
                                                                              Colors.black,
                                                                          thickness:
                                                                              0.3,
                                                                        ),
                                                                      )
                                                                    ],
                                                                  ),
                                                                );
                                                              }),
                                                        ],
                                                      ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ).then((value) {
                                    setState(() {});
                                  });
                                },
                                child: TextField(
                                  controller: serviceController,
                                  onChanged: (val) {
                                    setState(() {});
                                    setState(() {
                                      disableBtn;
                                    });
                                  },
                                  style: TextStyle(
                                    color: const Color(0xFF4A4A4A),
                                    fontSize: 2 * SizeConfig.blockSizeVertical,
                                    fontFamily: 'fontRegular',
                                  ),
                                  decoration: InputDecoration(
                                    enabled: false,
                                    disabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                        width: 1.5,
                                        color: Color(0xFF616161),
                                      ),
                                    ),
                                    hintText: "Services",
                                    suffixIcon: Icon(
                                      Icons.arrow_drop_down_sharp,
                                      color: const Color(0XFFFDBF33),
                                      size: 4 * SizeConfig.blockSizeVertical,
                                    ),
                                    hintStyle: TextStyle(
                                      color: const Color(0xFF4A4A4A),
                                      fontSize:
                                          2 * SizeConfig.blockSizeVertical,
                                      fontFamily: 'fontRegular',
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
                                                    MaterialStateProperty
                                                        .all<Color>(const Color(
                                                            0XFFFDBF33)),
                                                shape:
                                                    MaterialStateProperty.all<
                                                        RoundedRectangleBorder>(
                                                  RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                  ),
                                                ),
                                              ),
                                              onPressed: null,
                                              child: Text(
                                                "Submit",
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: 2.4 *
                                                      SizeConfig
                                                          .blockSizeVertical,
                                                  fontFamily: 'fontHeading',
                                                  color:
                                                      const Color(0xFF282828),
                                                ),
                                              ),
                                            ),
                                          )
                                        : TextButton(
                                            key: ValueKey<Object>(redrawObject),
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
                                              if (!currentFocus
                                                  .hasPrimaryFocus) {
                                                currentFocus.unfocus();
                                              }
                                              if (generalRequestActive) {
                                                postGeneralRequest();
                                              } else if (emergencyActive) {
                                                postEmergencyRequest();
                                              }
                                            },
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
          ),
        );
      },
    );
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
  void dispose() {
    myFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    var size = MediaQuery.of(context).size;
    return SafeArea(
      child: WillPopScope(
        onWillPop: exitApp,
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
                            Get.offAllNamed(Routes.homeScreen);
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
                    height: 18 * SizeConfig.blockSizeVertical,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 2 * SizeConfig.blockSizeHorizontal),
                          child: Text(
                            "We can help you\n with:",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 4.5 * SizeConfig.blockSizeVertical,
                              fontFamily: 'fontHeading',
                              color: const Color(0xFF282828),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 100 * SizeConfig.blockSizeHorizontal,
                    height: 30 * SizeConfig.blockSizeVertical,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        SizedBox(
                          width: 45 * SizeConfig.blockSizeHorizontal,
                          height: size.height * 0.3,
                          child: GestureDetector(
                            onTap: () {
                              if (emergencyActive) {
                                setState(() {
                                  nameController.text = "";
                                  emailController.text = "";
                                  subjectController.text = "";
                                  serviceController.text = "";
                                  selectedRadio = "";
                                  name = "";
                                  email = "";
                                  subject = "";
                                  phoneNumber = "";
                                  service = "";
                                });
                              }
                              if (serviceList.isEmpty) {
                                getServices("General Request");
                              } else {
                                bottomSheet("General Request");
                              }
                              setState(() {
                                generalRequestActive = true;
                                emergencyActive = false;
                              });
                            },
                            child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  side: const BorderSide(
                                    color: Colors.grey,
                                    width: 0.3,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(
                                        2 * SizeConfig.blockSizeHorizontal,
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(16),
                                        child: const Image(
                                          image: AssetImage(
                                              "assets/general-request-img.jpg"),
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        "General Request",
                                        style: TextStyle(
                                          fontSize: 1.7 *
                                              SizeConfig.blockSizeVertical,
                                          fontFamily: 'fontHeading',
                                          color: const Color(0xFF282828),
                                        ),
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                        ),
                        SizedBox(
                          width: 45 * SizeConfig.blockSizeHorizontal,
                          height: size.height * 0.3,
                          child: GestureDetector(
                            onTap: () {
                              if (generalRequestActive) {
                                setState(() {
                                  nameController.text = "";
                                  emailController.text = "";
                                  subjectController.text = "";
                                  serviceController.text = "";
                                  selectedRadio = "";
                                  name = "";
                                  email = "";
                                  subject = "";
                                  phoneNumber = "";
                                  service = "";
                                });
                              }
                              if (serviceList.isEmpty) {
                                getServices("Emergency");
                              } else {
                                bottomSheet("Emergency");
                              }
                              setState(() {
                                generalRequestActive = false;
                                emergencyActive = true;
                              });
                            },
                            child: Card(
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  side: const BorderSide(
                                    color: Colors.grey,
                                    width: 0.3,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(
                                        2 * SizeConfig.blockSizeHorizontal,
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(16),
                                        child: const Image(
                                          image: AssetImage(
                                              "assets/emergency-img.jpg"),
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        "Emergency",
                                        style: TextStyle(
                                          fontSize: 1.7 *
                                              SizeConfig.blockSizeVertical,
                                          color: const Color(0xFF282828),
                                          fontFamily: 'fontHeading',
                                        ),
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 2 * SizeConfig.blockSizeVertical,
                  ),
                  SizedBox(
                    width: 100 * SizeConfig.blockSizeHorizontal,
                    height: 30 * SizeConfig.blockSizeVertical,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        SizedBox(
                          width: 45 * SizeConfig.blockSizeHorizontal,
                          height: size.height * 0.3,
                          child: GestureDetector(
                            onTap: () {
                              letsRoofServices();
                            },
                            child: Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  side: const BorderSide(
                                    color: Colors.grey,
                                    width: 0.3,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(
                                        2 * SizeConfig.blockSizeHorizontal,
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(16),
                                        child: const Image(
                                          image: AssetImage(
                                              "assets/lets-roof-services.jpg"),
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        "Let's Roof Services",
                                        style: TextStyle(
                                          fontSize: 1.7 *
                                              SizeConfig.blockSizeVertical,
                                          fontFamily: 'fontHeading',
                                          color: const Color(0xFF282828),
                                        ),
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                        ),
                        SizedBox(
                          width: 45 * SizeConfig.blockSizeHorizontal,
                          height: size.height * 0.3,
                          child: GestureDetector(
                            onTap: () {
                              showRedirectionSheet();
                            },
                            child: Card(
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  side: const BorderSide(
                                    color: Colors.grey,
                                    width: 0.3,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(
                                        2 * SizeConfig.blockSizeHorizontal,
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(16),
                                        child: const Image(
                                          image: AssetImage(
                                              "assets/lets-roof-client-portal.jpg"),
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                    Flexible(
                                      child: Text(
                                        "Let's Roof Client Portal",
                                        style: TextStyle(
                                          fontSize: 1.7 *
                                              SizeConfig.blockSizeVertical,
                                          fontFamily: 'fontHeading',
                                          color: const Color(0xFF282828),
                                        ),
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                        ),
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
  }
}
