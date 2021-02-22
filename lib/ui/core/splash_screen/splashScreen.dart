import 'dart:async';
import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/constants/assest_path.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/authService.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/login.dart';
import 'package:flutter/material.dart';

/// Component UI
class SplashScreen extends StatefulWidget {
  SplashScreen();
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

/// Component UI
class _SplashScreenState extends State<SplashScreen> {
  _SplashScreenState();
  @override

  /// Setting duration in splash screen
  startTime() async {
    return new Timer(Duration(milliseconds: 2000), navigatorToDashboardPage);
  }

  /// To navigate layout change
  void navigatorToDashboardPage() async {
    AuthService appAuth = AuthService();
    var isAuthenticated = await appAuth.isAuthenticated();
    if (isAuthenticated) {
      appAuth.initAction().then((value) =>
          Application.router.navigateTo(context, Routes.completeRegistration));
    } else
      Application.router.navigateTo(context, Routes.login);
  }

  /// Declare startTime to InitState
  @override
  void initState() {
    super.initState();
    startTime();
  }

  /// Code Create UI Splash Screen
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        /// Set Background image in splash screen layout (Click to open code)
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(AssetPath.splashScreen), fit: BoxFit.cover)),
        child: Container(
          /// Set gradient black in image splash screen (Click to open code)
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [
                Color.fromRGBO(0, 0, 0, 0.1),
                Color.fromRGBO(0, 0, 0, 0.1)
              ],
                  begin: FractionalOffset.topCenter,
                  end: FractionalOffset.bottomCenter)),
          child: Center(
            child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: <Widget>[
                  //     Image.asset(AssetPath.logo, height: 35.0),
                  //     Padding(
                  //       padding: const EdgeInsets.only(left: 17.0, top: 7.0),
                  //       child: Text(
                  //         "Mobility Intel",
                  //         style: TextStyle(
                  //             fontFamily: "Sans",
                  //             color: Colors.white,
                  //             fontSize: 32.0,
                  //             fontWeight: FontWeight.w300,
                  //             letterSpacing: 3.9),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
