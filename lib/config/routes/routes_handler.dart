import 'package:MobilityIntelMobileApp/ui/core/auth/forget_password.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/login.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/signup.dart';
import 'package:MobilityIntelMobileApp/ui/core/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:MobilityIntelMobileApp/ui/core/splash_screen/splashScreen.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';

var rootHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return SplashScreen();
});

var loginHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return Login();
});

var signupHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return SignUp();
});

// var splashScreenHandler = Handler(
//     handlerFunc: (BuildContext context, Map<String, List<String>> params) {
//   return SplashScreen();
// });

var forgetPasswordHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return ForgetPassword();
});
