import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:easy_mask/easy_mask.dart';

import 'package:MobilityIntelMobileApp/constants/assest_path.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/bloc/authentication_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/complete_registration/bloc/complete_registration_Bloc_public.dart';
import 'package:MobilityIntelMobileApp/utils/ui/app_dialogs.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class CompleteRegistrationScreen extends StatefulWidget {
  @override
  _CompleteRegistrationScreenState createState() =>
      _CompleteRegistrationScreenState();
}

class _CompleteRegistrationScreenState extends State<CompleteRegistrationScreen>
    with TickerProviderStateMixin {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _businessNameController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();

  AnimationController _controller;

  Animation _animation;
  bool _introShow = false;
  String _fullName, _businessName, _phoneNumber;
  bool _agree = false, isLoading = false;
  @override
  void dispose() {
    _controller.dispose();
    _introShow = false;

    super.dispose();
  }

  @override
  void initState() {
    // void handler(status) {
    //   if (status == AnimationStatus.completed) {
    //     _animation.removeStatusListener(handler);
    //     _controller.reset();
    //     _animation = Tween(begin: 1.0, end: 0).animate(CurvedAnimation(
    //       parent: _controller,
    //       curve: Curves.fastLinearToSlowEaseIn,
    //     ))
    //       ..addStatusListener((status) {
    //         if (status == AnimationStatus.completed) {
    //           Navigator.pop(context);
    //         }
    //       });
    //     _controller.forward();
    //   }
    // }

    super.initState();

    _controller =
        AnimationController(vsync: this, duration: Duration(seconds: 1));

    _animation = Tween(begin: 1.0, end: 0).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.fastOutSlowIn,
    ));
    Future.delayed(Duration(milliseconds: 300), () {
      _introShow = true;
    });
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CompleteRegistrationBloc(),
      child: BlocConsumer<CompleteRegistrationBloc, CompleteRegistrationState>(
        listener: (context, state) {
          if (state is RegistrationProfileInitial) {
            ///Initial state
          }
          if (state is RegistrationProfileLoading) {
            isLoading = true;
          }
          if (state is RegistrationProfileComplated) {
            isLoading = false;
            Application.router.navigateTo(context, Routes.verifyPhone);
          }
          if (state is RegistrationProfileError) {
            isLoading = false;
            // show the dialog
            showErrorDialog(context, state.errorMessage);
          }
        },
        builder: (context, state) => _buildForm(context),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    _controller.forward();
    final double width = MediaQuery.of(context).size.width;

    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget child) {
        return Form(
          key: _formKey,
          child: Scaffold(
            body: Container(
              height: double.infinity,
              width: double.infinity,

              /// Set Background image in splash screen layout (Click to open code)
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
              ),
              child: Stack(
                children: <Widget>[
                  Container(
                    height: double.infinity,
                    width: double.infinity,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 25, left: 28),
                                child: Column(
                                  children: [
                                    Image.asset(
                                      AssetPath.logo2,
                                      width: 156,
                                    ),
                                  ],
                                ),
                              ),
                              Spacer(),
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 25, right: 28),
                                child: GestureDetector(
                                  onTap: () {
                                    BlocProvider.of<AuthenticationBloc>(context)
                                        .add(LoggedOut());
                                  },
                                  child: Text(
                                    "Logout",
                                    style: TextStyle(
                                      fontFamily: "RedHatText",
                                      color: Colors.white,
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          Padding(
                            padding: EdgeInsets.only(top: 20, left: 60),
                            child: AnimatedOpacity(
                              duration: Duration(milliseconds: 800),
                              opacity: _introShow ? 1.0 : 0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    "Welcome to Mobility Intel",
                                    style: TextStyle(
                                      fontFamily: "RedHatText",
                                      color: Colors.white,
                                      fontSize: 24.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 60),
                            child: AnimatedOpacity(
                              duration: Duration(milliseconds: 800),
                              opacity: _introShow ? 1.0 : 0,
                              child: Text(
                                "It's just a few seconds to complete your registration, please fill the required information to start",
                                style: TextStyle(
                                  fontFamily: "RedHatText",
                                  fontSize: 24,
                                  color: const Color(0xFFAFAFAF),
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ),

                          ///
                          ///Full Name
                          ///
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 20.0, right: 20.0, top: 40.0),
                            child: Transform(
                              transform: Matrix4.translationValues(
                                  _animation.value * width, 0.0, 0.0),
                              child: Column(
                                children: <Widget>[
                                  Container(
                                    height: 53.5,
                                    decoration: BoxDecoration(
                                      color: Colors.black26,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(5.0)),
                                      border: Border.all(
                                        color: Theme.of(context).primaryColor,
                                        width: 0.15,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          left: 15.0, right: 15.0),
                                      child: Theme(
                                        data: ThemeData(
                                            hintColor: Colors.transparent),
                                        child: TextFormField(
                                          validator: (input) {
                                            if (input.isEmpty) {
                                              return 'Please type full name';
                                            } else
                                              return null;
                                          },
                                          onSaved: (input) => _fullName = input,
                                          style: new TextStyle(
                                              color: Colors.white),
                                          textAlign: TextAlign.start,
                                          controller: _fullNameController,
                                          keyboardType: TextInputType.name,
                                          autocorrect: false,
                                          autofocus: false,
                                          textCapitalization:
                                              TextCapitalization.words,
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(
                                                RegExp(r'[A-Za-z\s]+'))
                                          ],
                                          decoration: InputDecoration(
                                              border: InputBorder.none,
                                              contentPadding:
                                                  EdgeInsets.all(0.0),
                                              filled: true,
                                              fillColor: Colors.transparent,
                                              labelText: 'Full Name',
                                              hintStyle: TextStyle(
                                                  color: Colors.white),
                                              labelStyle: TextStyle(
                                                  color: Colors.white70,
                                                  fontSize: 20)),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          ///
                          ///Business Name
                          ///
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 20.0, right: 20.0, top: 10.0),
                            child: Transform(
                              transform: Matrix4.translationValues(
                                  _animation.value * width, 0.0, 0.0),
                              child: Column(
                                children: <Widget>[
                                  Container(
                                    height: 53.5,
                                    decoration: BoxDecoration(
                                      color: Colors.black26,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(5.0)),
                                      border: Border.all(
                                        color: Theme.of(context).primaryColor,
                                        width: 0.15,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          left: 15.0, right: 15.0),
                                      child: Theme(
                                        data: ThemeData(
                                            hintColor: Colors.transparent),
                                        child: TextFormField(
                                          validator: (input) {
                                            if (input.isEmpty) {
                                              return 'Please type business name';
                                            } else
                                              return null;
                                          },
                                          onSaved: (input) =>
                                              _businessName = input,
                                          style: new TextStyle(
                                              color: Colors.white),
                                          textAlign: TextAlign.start,
                                          controller: _businessNameController,
                                          keyboardType: TextInputType.name,
                                          autocorrect: false,
                                          autofocus: false,
                                          decoration: InputDecoration(
                                              border: InputBorder.none,
                                              contentPadding:
                                                  EdgeInsets.all(0.0),
                                              filled: true,
                                              fillColor: Colors.transparent,
                                              labelText: 'Business Name',
                                              hintStyle: TextStyle(
                                                  color: Colors.white),
                                              labelStyle: TextStyle(
                                                  color: Colors.white70,
                                                  fontSize: 20)),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          ///
                          ///Phone Number
                          ///
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 20.0, right: 20.0, top: 10.0),
                            child: Transform(
                              transform: Matrix4.translationValues(
                                  _animation.value * width, 0.0, 0.0),
                              child: Column(
                                children: <Widget>[
                                  Container(
                                    height: 53.5,
                                    decoration: BoxDecoration(
                                      color: Colors.black26,
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(5.0)),
                                      border: Border.all(
                                        color: Theme.of(context).primaryColor,
                                        width: 0.15,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          left: 15.0, right: 15.0),
                                      child: Theme(
                                        data: ThemeData(
                                            hintColor: Colors.transparent),
                                        child: TextFormField(
                                          validator: (input) {
                                            if (input.isEmpty) {
                                              return 'Please type phone number';
                                            } else
                                              return null;
                                          },
                                          onSaved: (input) =>
                                              _phoneNumber = input,
                                          style: new TextStyle(
                                              color: Colors.white),
                                          textAlign: TextAlign.start,
                                          controller: _phoneNumberController,
                                          keyboardType: TextInputType.phone,
                                          inputFormatters: <TextInputFormatter>[
                                            TextInputMask(
                                                mask: '\\+99999999999999999')
                                          ],
                                          autocorrect: false,
                                          autofocus: false,
                                          decoration: InputDecoration(
                                              border: InputBorder.none,
                                              contentPadding:
                                                  EdgeInsets.all(0.0),
                                              filled: true,
                                              fillColor: Colors.transparent,
                                              labelText: 'Phone Number',
                                              hintStyle: TextStyle(
                                                  color: Colors.white30),
                                              labelStyle: TextStyle(
                                                  color: Colors.white70,
                                                  fontSize: 20)),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 20.0,
                          ),
                          AnimatedOpacity(
                            duration: Duration(milliseconds: 800),
                            opacity: _introShow ? 1.0 : 0,
                            child: FormField(
                                builder: (state) {
                                  return CheckboxListTile(
                                    controlAffinity:
                                        ListTileControlAffinity.leading,
                                    value: _agree,
                                    title: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 10),
                                          child: Text.rich(TextSpan(
                                            children: [
                                              TextSpan(
                                                  text: " I agree to the",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontFamily: "RedHatText",
                                                    fontSize: 20,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  )),
                                              TextSpan(
                                                  text: " Privacy Policy ",
                                                  style: TextStyle(
                                                    fontFamily: "RedHatText",
                                                    fontSize: 20,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                                  recognizer:
                                                      new TapGestureRecognizer()
                                                        ..onTap = () async {
                                                          if (await canLaunch(
                                                              "https://mobilityintel.com/#/privacy")) {
                                                            await launch(
                                                              "https://mobilityintel.com/#/privacy",
                                                              forceSafariVC:
                                                                  false,
                                                            );
                                                          }
                                                        }),
                                              TextSpan(
                                                  text: ",",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontFamily: "RedHatText",
                                                    fontSize: 20,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  )),
                                              TextSpan(
                                                  text: " EULA terms ",
                                                  style: TextStyle(
                                                    fontFamily: "RedHatText",
                                                    fontSize: 20,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                                  recognizer:
                                                      new TapGestureRecognizer()
                                                        ..onTap = () async {
                                                          if (await canLaunch(
                                                              "https://mobilityintel.com/#/EULA")) {
                                                            await launch(
                                                              "https://mobilityintel.com/#/EULA",
                                                              forceSafariVC:
                                                                  false,
                                                            );
                                                          }
                                                        }),
                                              TextSpan(
                                                  text: " and ",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontFamily: "RedHatText",
                                                    fontSize: 20,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  )),
                                              TextSpan(
                                                  text: " Terms of Service",
                                                  style: TextStyle(
                                                    fontFamily: "RedHatText",
                                                    fontSize: 20,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                  ),
                                                  recognizer:
                                                      new TapGestureRecognizer()
                                                        ..onTap = () async {
                                                          if (await canLaunch(
                                                              "https://mobilityintel.com/#/term")) {
                                                            await launch(
                                                              "https://mobilityintel.com/#/term",
                                                              forceSafariVC:
                                                                  true,
                                                            );
                                                          }
                                                        }),
                                            ],
                                            text: " ",
                                            style: TextStyle(
                                                color: Colors.blue,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w100),
                                          )),
                                        ),
                                        // Text(
                                        //     " I agree to the Privacy Policy and Terms of Service",

                                        //     style: TextStyle(
                                        //       fontFamily: "RedHatText",
                                        //       fontSize: 20,
                                        //       fontWeight: FontWeight.normal,
                                        //     )),
                                      ],
                                    ),
                                    checkColor: Theme.of(context)
                                        .textSelectionTheme
                                        .selectionColor,
                                    subtitle: Text(
                                      state.errorText ?? '',
                                      style: TextStyle(
                                        color: Theme.of(context).errorColor,
                                      ),
                                    ),
                                    activeColor: Theme.of(context).accentColor,
                                    onChanged: (bool value) {
                                      setState(() {
                                        _agree = value;
                                      });
                                    },
                                  );
                                },
                                validator: (value) {
                                  if (!_agree) {
                                    return 'You have to accept terms to continue';
                                  } else {
                                    return null;
                                  }
                                },
                                autovalidateMode: AutovalidateMode.always),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(
                                left: 20.0, right: 20.0, top: 20.0),
                            child: AnimatedOpacity(
                              duration: Duration(milliseconds: 800),
                              opacity: _introShow ? 1.0 : 0,
                              child: GestureDetector(
                                onTap: () {
                                  final formState = _formKey.currentState;
                                  if (formState.validate()) {
                                    formState.validate();
                                    formState.save();

                                    final submitProfileEvent =
                                        new SubmitProfileEvent(_fullName,
                                            _businessName, _phoneNumber);

                                    final completeRegistrationBloc =
                                        BlocProvider.of<
                                            CompleteRegistrationBloc>(context);

                                    completeRegistrationBloc
                                        .add(submitProfileEvent);
                                  }
                                },
                                child: Container(
                                  height: 50.0,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(0.0)),
                                    color: Theme.of(context).canvasColor,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Center(
                                        child: Text(
                                          "Next",
                                          style: TextStyle(
                                              color:
                                                  Theme.of(context).accentColor,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 20.0,
                                              letterSpacing: 1.0),
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Visibility(
                                          visible: isLoading,
                                          child: SizedBox(
                                              width: 20,
                                              height: 20,
                                              child:
                                                  new CircularProgressIndicator()))
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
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
