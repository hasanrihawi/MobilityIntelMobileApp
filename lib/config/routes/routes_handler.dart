import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/login/login.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/complete_registration/screens/complete_registration_screen.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/forget_password.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/signup.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/verify_phone/screens/verify_phone_screen.dart';
import 'package:MobilityIntelMobileApp/ui/core/main_shell/main_shell.dart';
import 'package:MobilityIntelMobileApp/ui/core/splash_screen/splashScreen.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';

var rootHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return CompleteRegistrationScreen();
});

var shellHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return MainShell();
});

var loginHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return Login();
});

var signupHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return SignUp();
});

var forgetPasswordHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return ForgetPassword();
});

var verifyPhoneHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return VerifyPhoneScreen();
});

var completeRegistrationHandler = Handler(
    handlerFunc: (BuildContext context, Map<String, List<String>> params) {
  return CompleteRegistrationScreen();
});
