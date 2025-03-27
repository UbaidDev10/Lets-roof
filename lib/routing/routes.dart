// ignore_for_file: depend_on_referenced_packages
import 'package:lets_roof/ConfirmationScreen.dart';
import 'package:lets_roof/HomeScreen.dart';
import 'package:get/get.dart';
import 'package:lets_roof/Services/servicesScreen.dart';
import 'package:lets_roof/SplashScreen.dart';

class Routes {
  static const String homeScreen = '/homeScreen';
  static const String serviceScreen = '/serviceScreen';
  static const String confirmationScreen = '/confirmationScreen';
  static const String splashScreen = '/splashScreen';

  static var list = [
    GetPage(
      name: homeScreen,
      page: () => const HomeScreen(),
    ),
    GetPage(
      name: serviceScreen,
      page: () => const ServiceScreen(),
    ),
    GetPage(
      name: confirmationScreen,
      page: () => const ConfirmationScreen(),
    ),
    GetPage(
      name: splashScreen,
      page: () => const SplashScreen(),
    ),
  ];
}
