import 'dart:async';
import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
import 'package:MobilityIntelMobileApp/constants/assest_path.dart';
import 'package:MobilityIntelMobileApp/ui/core/account_info/screens/account_info_screen.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/authService.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/bloc/authentication_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/complete_registration/screens/complete_registration_screen.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/initial_tags/screens/initial_tags_screen.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/login/login.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/verify_phone/screens/verify_phone_screen.dart';
import 'package:MobilityIntelMobileApp/ui/core/main_shell/main_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

  /// Code Create UI Splash Screen
  Widget build(BuildContext context) {
    return AccountInfoScreen();
    return SafeArea(child: BlocBuilder<AuthenticationBloc, AuthenticationState>(
      builder: (context, state) {
        AuthenticationBloc authBloc;
        authBloc = BlocProvider.of<AuthenticationBloc>(context);
        if (state is AuthenticationLoading) {
          return splashUi();
        }
        if (state is AuthenticationUnauthenticated) {
          print('Splash AuthenticationUnauthenticated');
          return Login();
        }
        if (state is AuthenticationAuthenticated) {
          print('Splash AuthenticationAuthenticated');
          return MainShell();
        }
        if (state is AuthenticationAuthenticatedNeedInformation) {
          print('Splash AuthenticationAuthenticated');
          return CompleteRegistrationScreen();
        }
        if (state is AuthenticationFailure) {
          print('Splash AuthenticationFailure');
          // show error message
          return Center(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text('error'),
              FlatButton(
                textColor: Theme.of(context).primaryColor,
                child: Text('Retry'),
                onPressed: () {
                  authBloc.add(NewTokenRequested());
                },
              )
            ],
          ));
        }
        print('show Splash');
        // show splash screen
        return splashUi();
      },
    ));
  }

  Scaffold splashUi() {
    return Scaffold(
      backgroundColor: DarkColors.background,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(color: DarkColors.background),
        child: Center(
          child: CircularProgressIndicator(
            backgroundColor: DarkColors.background,
          ),
        ),
      ),
    );
  }
}
