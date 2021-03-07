import 'dart:developer';
import 'dart:ffi';

import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/constants/assest_path.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/authService.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/bloc/authentication_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:particles_flutter/particles_flutter.dart';

class Login extends StatefulWidget {
  Login();
  @override
  LoginState createState() => LoginState();
}

class LoginState extends State<Login> {
  LoginState();

  @override
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _email, _pass;
  bool _visible = true;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  _getVideoBackground() {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AssetPath.getStarted),
          fit: BoxFit.cover,
        ),
      ),
      child: AnimatedOpacity(
          opacity: _visible ? 1.0 : 0.0,
          duration: Duration(milliseconds: 1000),
          child: Center(
            child: Container(
              child: Center(
                child: CircularParticle(
                    awayRadius: 80,
                    numberOfParticles: 140,
                    speedOfParticles: 0.3,
                    height: screenHeight,
                    width: screenWidth,
                    onTapAnimation: true,
                    particleColor: Colors.white10,
                    awayAnimationDuration: Duration(milliseconds: 10),
                    maxParticleSize: 4,
                    isRandSize: false,
                    isRandomColor: true,
                    randColorList: [
                      Colors.white10,
                    ],
                    awayAnimationCurve: Curves.easeInOutBack,
                    enableHover: false,
                    hoverColor: Colors.white,
                    hoverRadius: 90,
                    connectDots: true //not recommended
                    ),
              ),
            ),
          )),
    );
  }

  _getContent1() {
    AuthService appAuth = AuthService();
    MediaQueryData mediaQuery = MediaQuery.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: <Widget>[
        SizedBox(
          height: 50.0,
        ),
        Text(
          "Mobility Intel",
          style: TextStyle(color: Colors.white, fontSize: 40),
        ),
        Container(
          margin: const EdgeInsets.only(left: 30.0, right: 30.0, top: 40.0),
          alignment: Alignment.center,
          child: Column(
            children: [
              Text(
                "Welcome to Mobility Intel",
                textAlign: TextAlign.left,
                style: TextStyle(color: Colors.white, fontSize: 25),
              ),
              Text(
                "It's just a few seconds to complete your registration, please fill the required information to start",
                textAlign: TextAlign.left,
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ],
          ),
        ),
        Spacer(),
      ],
    );
  }

  _getEx() {
    double startLogoHeight = MediaQuery.of(context).size.height / 4;
    return Stack(
      children: <Widget>[
        ///
        /// Set image in top
        ///
        // Padding(
        //   padding: const EdgeInsets.only(top: 35, left: 30),
        //   child: Container(
        //     width: 156,
        //     decoration: BoxDecoration(
        //         image: DecorationImage(
        //             image: AssetImage(AssetPath.logo2),
        //             alignment: Alignment.topLeft)),
        //   ),
        // ),
        Container(
          height: double.infinity,
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Padding(
                  padding:
                      EdgeInsets.only(top: startLogoHeight.toDouble(), left: 0),
                  child: Center(
                    child: Image.asset(
                      AssetPath.lightLogo,
                      width: 256,
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    "Welcome to Mobility Intel",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "RedHatText",
                      color: Colors.white,
                      fontSize: 25.0,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    "Pricing Engine, Business Communications & More",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "RedHatText",
                      fontSize: 24,
                      color: const Color(0xFFAFAFAF),
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 20.0, right: 20.0, top: 20.0),
                  child: GestureDetector(
                    onTap: () {
                      BlocProvider.of<AuthenticationBloc>(context)
                          .add(NewTokenRequested());
                    },
                    child: Container(
                      height: 50.0,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(0.0)),
                        color: Theme.of(context).canvasColor,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Center(
                            child: Text(
                              "Get Started",
                              style: TextStyle(
                                  color: Theme.of(context).accentColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20.0,
                                  letterSpacing: 1.0),
                            ),
                          ),
                          SizedBox(width: 10),
                          // Visibility(
                          //     visible: isLoading,
                          //     child: SizedBox(
                          //         width: 20,
                          //         height: 20,
                          //         child: new CircularProgressIndicator()))
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  _getContent() {
    AuthService appAuth = AuthService();
    // appAuth.isAuthenticated().then((value) => {
    //       if (value) {Application.router.navigateTo(context, Routes.shell)}
    //     });

    MediaQueryData mediaQuery = MediaQuery.of(context);

    return Form(
      key: _formKey,
      child: Scaffold(
        body: Container(
          height: double.infinity,
          width: double.infinity,

          /// Set Background image in splash screen layout (Click to open code)
          decoration:
              BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor),
          child: Stack(
            children: <Widget>[
              ///
              /// Set image in top
              ///
              Container(
                height: 219.0,
                width: double.infinity,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(AssetPath.loginHeader),
                        fit: BoxFit.cover)),
              ),
              Container(
                height: double.infinity,
                width: double.infinity,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                        padding: EdgeInsets.only(
                            top: mediaQuery.padding.top + 220.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Image.asset(AssetPath.logo, height: 35.0),
                            Padding(
                              padding:
                                  const EdgeInsets.only(left: 17.0, top: 0),
                              child: Text(
                                AppConstants.appFullName,
                                style: TextStyle(
                                    fontFamily: "Sans",
                                    color: Colors.white,
                                    fontSize: 27.0,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: 3.5),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 100.0,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 20.0, right: 20.0, top: 40.0),
                        child: BlocConsumer<AuthenticationBloc,
                            AuthenticationState>(
                          builder: (BuildContext context, state) {
                            return GestureDetector(
                              onTap: () async {
                                BlocProvider.of<AuthenticationBloc>(context)
                                    .add(NewTokenRequested());
                                // var isAuthenticated =
                                //     await appAuth.isAuthenticated();
                                // if (isAuthenticated) {
                                //   Application.router
                                //       .navigateTo(context, Routes.shell);
                                // } else
                                // await appAuth.loginAction().then((value) => {
                                //       log('Got new token, redirect to home'),
                                //       Application.router.navigateTo(context,
                                //           Routes.completeRegistration)
                                //     });
                              },
                              child: Container(
                                height: 50.0,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(0.0)),
                                  color: Theme.of(context).primaryColor,
                                ),
                                child: Center(
                                  child: Text(
                                    "Get Started",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 20.0,
                                        letterSpacing: 1.0),
                                  ),
                                ),
                              ),
                            );
                          },
                          listener: (BuildContext context, state) {
                            if (state
                                is AuthenticationAuthenticatedNeedInformation) {
                              Application.router.navigateTo(
                                  context, Routes.completeRegistration);
                            }
                          },
                        ),
                      ),

//                  Padding(
//                    padding: const EdgeInsets.only(left:20.0,right: 20.0,bottom: 15.0),
//                    child: Container(width: double.infinity,height: 0.15,color: Theme.of(context).primaryColor,),
//                  ),
//                  Text("Register",style: TextStyle(color: Theme.of(context).primaryColor,fontSize: 17.0,fontWeight: FontWeight.w800),),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          children: <Widget>[
            _getVideoBackground(),
            _getEx(),
          ],
        ),
      ),
    );
  }

  Widget buildTextFeild({
    String hint,
    TextEditingController controller,
    TextInputType keyboardType,
    bool obscure,
    String icon,
    TextAlign textAlign,
    Widget widgetIcon,
  }) {
    return Column(
      children: <Widget>[
        Container(
          height: 53.5,
          decoration: BoxDecoration(
            color: Colors.black26,
//              color: Color(0xFF282E41),
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
            border: Border.all(
              color: Theme.of(context).primaryColor,
              width: 0.15,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 12.0, right: 12.0, top: 10.0),
            child: Theme(
              data: ThemeData(hintColor: Colors.transparent),
              child: Padding(
                padding: const EdgeInsets.only(left: 10.0),
                child: TextFormField(
                  style: new TextStyle(color: Colors.white),
                  textAlign: textAlign,
                  obscureText: obscure,
                  controller: controller,
                  keyboardType: keyboardType,
                  autocorrect: false,
                  autofocus: false,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      icon: Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: widgetIcon,
                      ),
                      contentPadding: EdgeInsets.all(0.0),
                      filled: true,
                      fillColor: Colors.transparent,
                      labelText: hint,
                      hintStyle: TextStyle(color: Colors.white),
                      labelStyle: TextStyle(
                        color: Colors.white70,
                      )),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
