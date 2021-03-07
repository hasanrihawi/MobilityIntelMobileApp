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

class LoginState extends State<Login> with TickerProviderStateMixin {
  LoginState();

  @override
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    bool _introShow = false;
    super.dispose();
  }

  Animation animation;
  AnimationController animationController;
  @override
  void initState() {
    super.initState();
    // Future.delayed(Duration(milliseconds: 300), () {
    //   _introShow = true;
    //   widget1Opacity = 1.0;
    // });
    animationController = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    );

    animation = Tween(begin: -1.0, end: 0.0).animate(CurvedAnimation(
        parent: animationController, curve: Curves.fastOutSlowIn));
    animationController.forward();
  }

  bool _introShow;
  double widget1Opacity = 0.0;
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
      ),
    );
  }

  _getContent() {
    double startLogoHeight = MediaQuery.of(context).size.height / 4;
    return Stack(
      children: <Widget>[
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          children: <Widget>[
            _getVideoBackground(),
            FadeTransition(
                opacity: animationController
                    .drive(CurveTween(curve: Curves.easeOut)),
                child: _getContent())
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
