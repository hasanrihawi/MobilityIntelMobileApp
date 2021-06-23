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
import 'package:MobilityIntelMobileApp/ui/views/chat/service/localChatService.dart';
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

  /// Code Create UI Splash Screen
  Widget build(BuildContext context) {
    //return AccountInfoScreen();
    return BlocProvider(
      create: (context) => AuthenticationBloc(),
      child: BlocConsumer<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {},
        builder: (context, state) => _buildForm(context, state),
      ),
    );
    //return InitialTagsScreen();
  }

  Scaffold splashUi() {
    return Scaffold(
      backgroundColor: DarkColors.background,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(color: DarkColors.background),
        child: Center(
          child: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Satellites are moving in position, Please wait"),
                ),
                CircularProgressIndicator(
                  backgroundColor: DarkColors.background,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _buildForm(BuildContext context, AuthenticationState state) {
    // log('state is ' + state.toString());
    if (state is AuthenticationLoading) {
      return splashUi();
    }
    if (state is AuthenticationUninitialized) {
      BlocProvider.of<AuthenticationBloc>(context).add(AppStarted());
    }
    if (state is AuthenticationUnauthenticated) {
      print('Splash AuthenticationUnauthenticated');
      return Login();
    }
    if (state is AuthenticationAuthenticated) {
      print('Splash AuthenticationAuthenticated');
      return MainShell();
    }
    if (state is AuthenticationAuthenticatedNeedTags) {
      return InitialTagsScreen();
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
              BlocProvider.of<AuthenticationBloc>(context)
                  .add(NewTokenRequested());
            },
          )
        ],
      ));
    }
    return SafeArea(child: splashUi());
  }
}
