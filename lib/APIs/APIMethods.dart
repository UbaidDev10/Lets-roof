// ignore_for_file: depend_on_referenced_packages

import 'dart:convert';
import 'dart:ui';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:lets_roof/main.dart';

class API {
  final JsonDecoder _decoder = const JsonDecoder();

  Future<dynamic> post(String url, body) {
    final headers = {'Content-Type': 'application/json'};
    final encoding = Encoding.getByName('utf-8');
    return http
        .post(Uri.parse("http://app.letsroofusa.com/api/$url"),
            body: body, headers: headers, encoding: encoding)
        .then((http.Response response) {
      final String res = response.body;
      final int statusCode = response.statusCode;
      if (statusCode < 200 || statusCode > 400) {
        EasyLoading.dismiss();
        Get.dialog(httpAlert());
        throw Exception("Error while fetching data");
      }
      return _decoder.convert(res);
    });
  }

  Future<dynamic> get(String url) async {
    return await http
        .get(Uri.parse("http://app.letsroofusa.com/api/$url"))
        .then((http.Response response) {
      final String res = response.body;
      final int statusCode = response.statusCode;
      if (statusCode < 200 || statusCode > 400) {
        EasyLoading.dismiss();
        Get.dialog(servicesError());
        throw Exception("Error while fetching data");
      }
      return _decoder.convert(res);
    });
  }

  httpAlert() {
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
                        children: [
                          Flexible(
                            child: Text(
                              "Something went wrong, please retry",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 2.5 * SizeConfig.blockSizeVertical,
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
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text(
                                "Retry",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 2.4 * SizeConfig.blockSizeVertical,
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
  }

  servicesError() {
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
                        children: [
                          Flexible(
                            child: Text(
                              "Failed to fetch services, please retry",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 2.5 * SizeConfig.blockSizeVertical,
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
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text(
                                "Retry",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 2.4 * SizeConfig.blockSizeVertical,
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
  }
}
