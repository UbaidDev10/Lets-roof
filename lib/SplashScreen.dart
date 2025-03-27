// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:lets_roof/HomeScreen.dart';
import 'package:lets_roof/main.dart';
import 'package:splash_view/splash_view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          width: 100 * SizeConfig.blockSizeHorizontal,
          height: 100 * SizeConfig.blockSizeVertical,
          child: SplashView(
            duration: const Duration(seconds: 4),
            backgroundColor: const Color(0XFFFDBF33),
            logo: Container(
              padding: EdgeInsets.all(15 * SizeConfig.blockSizeVertical),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: const Image(
                  image: AssetImage("assets/favicon.gif"),
                  fit: BoxFit.contain,
                ),
              ),
            ),
            done: Done(const HomeScreen(), animationDuration: Duration.zero),
          ),
        ),
      ),
    );
  }
}
