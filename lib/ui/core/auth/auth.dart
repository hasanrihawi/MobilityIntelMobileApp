import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import '../auth/authService.dart';
import 'package:flutter/material.dart';

class SignIn extends StatefulWidget {
  SignIn();
  @override
  SignInState createState() => SignInState();
}

class SignInState extends State<SignIn> {
  SignInState();

  @override
  Widget build(BuildContext context) {
    AuthService appAuth = AuthService();
    appAuth.isAuthenticated().then((value) => {
          if (value) {Application.router.navigateTo(context, Routes.shell)}
        });

    MediaQueryData mediaQuery = MediaQuery.of(context);
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration:
            BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor),
        child: Stack(
          children: <Widget>[],
        ),
      ),
    );
  }
}
