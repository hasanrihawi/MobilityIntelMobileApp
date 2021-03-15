import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';

import 'package:MobilityIntelMobileApp/constants/assest_path.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/verify_phone/bloc/verify_phone_bloc_public.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/flatRoundedButton.dart';
import 'package:MobilityIntelMobileApp/utils/ui/app_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class VerifyPhoneScreen extends StatefulWidget {
  @override
  _VerifyPhoneScreenState createState() => _VerifyPhoneScreenState();
}

class _VerifyPhoneScreenState extends State<VerifyPhoneScreen> {
  @override
  final TextEditingController _CodeController = TextEditingController();

  bool isLoading = false;
  String _code;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VerifyPhoneBloc(),
      child: BlocConsumer<VerifyPhoneBloc, VerifyPhoneState>(
        listener: (context, state) {
          EasyLoading.dismiss();

          if (state is VerifyPhoneInitial) {
            ///Initial state
          } else if (state is VerifyPhoneLoading) {
            //isLoading = true;
            EasyLoading.show(
                status: 'loading...', maskType: EasyLoadingMaskType.black);
          } else if (state is VerifyPhoneCodeResent) {
            isLoading = false;
          } else if (state is VerifyPhoneSuccess) {
            isLoading = false;
            Application.router.navigateTo(context, Routes.initialTags);
          } else if (state is VerifyPhoneFailed) {
            isLoading = false;
            //showErrorDialog(context, "The code you have enter is wrong");
            EasyLoading.showError(
                'SMS code is not valid, Make sure you are using valid code',
                duration: Duration(seconds: 5));
          } else if (state is VerifyPhoneError) {
            isLoading = false;
            EasyLoading.showError(state.errorMessage,
                duration: Duration(seconds: 5));
          }
        },
        builder: (context, state) => _buildForm(context),
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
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
              ///
              /// Set image in top
              ///
              Padding(
                padding: const EdgeInsets.only(top: 35, left: 30),
                child: Container(
                  width: 156,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(AssetPath.logo2),
                          alignment: Alignment.topLeft)),
                ),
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
                        padding: EdgeInsets.only(top: 120, left: 60),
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
                      Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Container(
                          width: 300,
                          child: Text(
                            "Please enter the code that sent to your mobile phone",
                            style: TextStyle(
                              fontFamily: "RedHatText",
                              fontSize: 24,
                              color: Colors.white70,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20.0,
                      ),

                      ///
                      ///Code
                      ///
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 20.0, right: 20.0, top: 10.0),
                        child: Column(
                          children: <Widget>[
                            Text(
                              "SMS Code",
                              style: new TextStyle(fontSize: 20),
                            ),
                            Container(
                              height: 70,
                              width: 300,
                              decoration: BoxDecoration(
                                color: Colors.black26,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5.0)),
                                border: Border.all(
                                  color: Theme.of(context).primaryColor,
                                  width: 0.15,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(
                                    left: 15.0, right: 15.0),
                                child: Theme(
                                  data:
                                      ThemeData(hintColor: Colors.transparent),
                                  child: TextFormField(
                                    validator: (input) {
                                      if (input.isEmpty) {
                                        return 'Please type code';
                                      }
                                    },
                                    onSaved: (input) => _code = input,
                                    style: new TextStyle(
                                      color: Colors.white,
                                      letterSpacing: 10,
                                      fontSize: 30,
                                    ),
                                    textAlign: TextAlign.center,
                                    controller: _CodeController,
                                    keyboardType: TextInputType.number,
                                    inputFormatters: <TextInputFormatter>[
                                      new MaskTextInputFormatter(
                                          mask: '######',
                                          filter: {"#": RegExp(r'[0-9]')})
                                    ],
                                    autocorrect: false,
                                    autofocus: true,
                                    decoration: InputDecoration(
                                        border: InputBorder.none,
                                        contentPadding:
                                            EdgeInsets.only(top: 20),
                                        filled: true,
                                        fillColor: Colors.transparent,
                                        hintStyle:
                                            TextStyle(color: Colors.white30),
                                        labelStyle: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 25)),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(right: 40.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            FlatButton(
                                textColor: Colors.white70,
                                onPressed: () {
                                  final checkCodeEvent = new ReSendCodeEvent();

                                  final verifyPhoneBloc =
                                      BlocProvider.of<VerifyPhoneBloc>(context);

                                  verifyPhoneBloc.add(checkCodeEvent);
                                },
                                child: Text(
                                  "Resend",
                                )),
                          ],
                        ),
                      ),

                      SizedBox(
                        height: 20.0,
                      ),

                      Padding(
                        padding: const EdgeInsets.only(
                            left: 20.0, right: 20.0, top: 20.0),
                        child: Container(
                          width: double.infinity,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Center(
                                child: Column(
                                  children: <Widget>[
                                    flatRoundedButton(
                                        "Verify",
                                        Theme.of(context).canvasColor,
                                        Theme.of(context).accentColor,
                                        300,
                                        57,
                                        24, () {
                                      final formState = _formKey.currentState;
                                      if (formState.validate()) {
                                        formState.validate();
                                        formState.save();

                                        final checkCodeEvent =
                                            new CheckCodeEvent(_code);

                                        final verifyPhoneBloc =
                                            BlocProvider.of<VerifyPhoneBloc>(
                                                context);

                                        verifyPhoneBloc.add(checkCodeEvent);
                                      }
                                    }),
                                    FlatButton(
                                        onPressed: () {
                                          Application.router.pop(context);
                                        },
                                        child: Text(
                                          "Back",
                                          style: TextStyle(
                                              color: Colors.white60,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 24),
                                        )),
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
                              SizedBox(width: 10),
                            ],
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
  }
}
