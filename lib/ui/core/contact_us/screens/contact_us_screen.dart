import 'dart:io';

import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/ui/core/contact_us/bloc/contact_us_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/flatRoundedButton.dart';
import 'package:MobilityIntelMobileApp/utils/Mixins/validation_mixins.dart';

// import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_sparkline/flutter_sparkline.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shimmer/shimmer.dart';
import 'package:MobilityIntelMobileApp/models/contactForm.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactUsScreen extends StatefulWidget {
  @override
  _ContactUsScreenState createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  ContactForm model = ContactForm();
  bool isSaving = false, isUploading = false;
  final _formKey = GlobalKey<FormState>();
  List<ContactReason> contactReason = [
    new ContactReason(name: "Interested in Mobility Intel’s customized solutions", id: "info@mobilityintel.com"),
    new ContactReason(name: "Providing Mobility Intel with a service", id: "info@mobilityintel.com,Finance@mobilityintel.com"),
    new ContactReason(name: "Partnership Inquiry", id: "info@mobilityintel.com,Finance@mobilityintel.com"),
    new ContactReason(name: "Investor Inquiry", id: "info@mobilityintel.com,Finance@mobilityintel.com"),
    new ContactReason(name: "Having troubles with our website", id: "Safwat@mobilityintel.com,info@mobilityintel.com"),
    new ContactReason(name: "Submitting feedback", id: "info@mobilityintel.com"),
    new ContactReason(name: "Membership Inquiry", id: "info@mobilityintel.com,Finance@mobilityintel.com"),
    new ContactReason(name: "Other", id: "info@mobilityintel.com"),

  ];


  var fullNameController = TextEditingController(text: ' ');
  var emailController = TextEditingController();
  var businessNameController = TextEditingController();
  var phoneController = TextEditingController(text: ' ');
  var subjectController = TextEditingController(text: ' ');
  var companyController = TextEditingController(text: ' ');
  var messageController = TextEditingController(text: ' ');

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ContactUsBloc(),
      child: BlocConsumer<ContactUsBloc, ContactUsState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          isSaving = false;
          isUploading = false;
          if (state is ContactUsLoading) {
          } else if (state is ContactUsSaving) {
            isSaving = true;
          } else if (state is ContactUsUploading) {
            isUploading = true;
          } else if (state is ContactUsSuccess) {
            EasyLoading.showSuccess('data has been sent',
                duration: Duration(seconds: 2));
            Application.router.pop(context);
          } else if (state is ContactUsError) {
            EasyLoading.showError(state.errorMessage,
                duration: Duration(seconds: 5));
          }
        },
        builder: (context, state) {
          return _buildScaffold(context, state);
        },
      ),
    );
  }

  Widget _buildScaffold(BuildContext context, ContactUsState state) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        brightness: Brightness.dark,
        centerTitle: true,
        title: Text(
          "Contact Us",
          style: TextStyle(color: Theme.of(context).textSelectionColor),
        ),
        iconTheme: IconThemeData(color: Theme.of(context).textSelectionColor),
        elevation: 0.0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      //body: _buildShimmerBody(context),
      body: _buildBody(context, state),
    );
  }

  _buildShimmerBody(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Theme.of(context).canvasColor,
      highlightColor: Theme.of(context).canvasColor.withOpacity(0.3),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            SizedBox(
              height: 10.0,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 25, right: 25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 20.0,
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: Theme.of(context).canvasColor,
                        borderRadius: BorderRadius.all(Radius.circular(10.0))),
                    height: 230.0,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  _buildBody(BuildContext context, ContactUsState state) {
    if (state is ContactUsLoading) return _buildShimmerBody(context);
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
          child: Column(
        children: [
          Image.network(
              'https://res.cloudinary.com/dezkbyau1/image/upload/v1623629404/app/1_ngfthk.jpg'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: ElevatedButton.icon(
                    onPressed:  () {
                      const url = 'sales@MobilityIntel.com';
                      _launchURL(url);
                    },
                    icon: Icon(
                      Icons.arrow_back_ios_rounded,
                      color: Colors.green,
                      size: 24.0,
                    ),
                    label: Text('Sales Department'),
                    style: ElevatedButton.styleFrom(
                        primary: Color.fromRGBO(43, 61, 85, 1),
                        onPrimary: Colors.white70,
                        textStyle: TextStyle(
                            color:Colors.blue ,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: ElevatedButton.icon(
                      onPressed:  () {
                        const url = 'Marketing@MobilityIntel.com';
                        _launchURL(url);
                      },
                      icon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: Colors.green,
                        size: 24.0,
                      ),
                      label: Text('Marketing & Public Relations'),
                      style: ElevatedButton.styleFrom(
                      primary: Color.fromRGBO(43, 61, 85, 1),
                      onPrimary: Colors.white70,
                      textStyle: TextStyle(
                          color:Colors.blue ,
                          fontWeight: FontWeight.bold)),),

                ),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: ElevatedButton.icon(
                      onPressed:  () {
                        const url = 'HR@MobilityIntel.com';
                        _launchURL(url);
                      },
                      icon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: Colors.green,
                        size: 24.0,
                      ),
                      label: Text('Career & HR Department'),
                    style: ElevatedButton.styleFrom(
                    primary:Color.fromRGBO(43, 61, 85, 1),
                        onPrimary: Colors.white70,
                        textStyle: TextStyle(
                            color:Colors.blue ,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
                Directionality(
                    textDirection: TextDirection.rtl,
                    child: ElevatedButton.icon(
                      onPressed:  () {
                        const url = 'Finance@Mobilityintel.com';
                        _launchURL(url);
                      },
                      icon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: Colors.green,
                        size: 24.0,
                      ),
                      label: Text('Investor Relations'),
                      style: ElevatedButton.styleFrom(
                    primary: Color.fromRGBO(43, 61, 85, 1),
                        onPrimary: Colors.white70,
                        textStyle: TextStyle(
                            color:Colors.blue ,
                            fontWeight: FontWeight.bold)),
                    )),

                SizedBox(
                  height: 10.0,
                ),
                SizedBox(
                  height: 20.0,
                ),

                ///Personal Info
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Theme.of(context).canvasColor,
                      borderRadius: BorderRadius.all(Radius.circular(10.0))),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 18.0, right: 18.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        SizedBox(
                          height: 20.0,
                        ),
                        Align(
                          child: Text(
                            "Contact Form",
                            style: Theme.of(context).textTheme.headline5,
                          ),
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Text("Full Name"),
                        TextFormField(
                          controller: fullNameController,
                          autovalidateMode: AutovalidateMode.always,
                          validator: (input) =>
                              input.isEmpty ? "Required" : null,
                          onChanged: (text) {
                            setState(() {
                              model.fullName = text;
                            });
                          },
                          decoration: InputDecoration(
                              hintText: "ex: Jon Snow",
                              hintStyle: TextStyle(fontSize: 15.0)),
                        ),
                        SizedBox(
                          height: 20.0,
                        ),
                        Text("Phone Number"),
                        TextFormField(
                          controller: phoneController,
                          autovalidateMode: AutovalidateMode.always,
                          validator: (input) =>
                              input.isEmpty ? "Required" : null,
                          onChanged: (text) {
                            setState(() {
                              model.phoneNumber = text;
                            });
                          },
                          decoration: InputDecoration(
                              hintText: "Phone Number",
                              hintStyle: TextStyle(fontSize: 15.0)),
                        ),
                        SizedBox(
                          height: 20.0,
                        ),
                        Text("Subject"),
                        TextFormField(
                          controller: subjectController,
                          autovalidateMode: AutovalidateMode.always,
                          validator: (input) =>
                              input.isEmpty ? "Required" : null,
                          onChanged: (text) {
                            setState(() {
                              model.subject = text;
                            });
                          },
                          decoration: InputDecoration(
                              hintText: "Subject",
                              hintStyle: TextStyle(fontSize: 15.0)),
                        ),
                        SizedBox(
                          height: 20.0,
                        ),

                        Text("Company Name"),
                        TextFormField(
                          controller: companyController,
                          autovalidateMode: AutovalidateMode.always,
                          validator: (input) =>
                          input.isEmpty ? "Required" : null,
                          onChanged: (text) {
                            setState(() {
                              model.company = text;
                            });
                          },
                          decoration: InputDecoration(
                              hintText: "Subject",
                              hintStyle: TextStyle(fontSize: 15.0)),
                        ),
                        SizedBox(
                          height: 20.0,
                        ),

                        Text("Email"),
                        TextFormField(
                          controller: emailController,
                          autovalidateMode: AutovalidateMode.always,
                          onChanged: (text) {
                            setState(() {
                              model.email = text;
                            });
                          },
                          validator: (input) =>
                              isEmailValid(input) || input.isEmpty
                                  ? null
                                  : "Not valid",
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                              hintText: "ex: example@website.com",
                              hintStyle: TextStyle(fontSize: 15.0)),
                        ),
                        SizedBox(
                          height: 20.0,
                        ),
                        Text("Reasons for a contact request"),
                        new DropdownButton<ContactReason>(
                          items: contactReason.map((j) {
                            return new DropdownMenuItem<ContactReason>(
                              value: j,
                              child: new Text(j.name),
                            );
                          }).toList(),
                          value: model.reason2,
                          isExpanded: true,
                          onChanged: (newValue) {
                            setState(() {
                              model.reason2 = newValue;
                            });
                          },
                        ),
                        SizedBox(
                          height: 10.0,
                        ),
                        Text("Message Box"),
                        TextFormField(
                          controller: messageController,
                          keyboardType: TextInputType.multiline,
                          maxLines: 3,
                          decoration: InputDecoration(
                              hintText: "",
                              hintStyle: TextStyle(fontSize: 15.0)),
                          onChanged: (text) {
                            setState(() {
                              model.message = text;
                            });
                          },
                        ),
                        SizedBox(
                          height: 20.0,
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(
                  height: 10.0,
                ),

                ///Save
                Container(
                  width: double.infinity,
                  child: flatRoundedButton(
                      "Send",
                      Theme.of(context).canvasColor,
                      Theme.of(context).accentColor,
                      300,
                      57,
                      24, () {
                    _saveBtn(context);
                  }, isLoading: isSaving),
                ),
                SizedBox(
                  height: 40.0,
                ),

                ///Personal Info
                Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: Theme.of(context).canvasColor,
                        borderRadius: BorderRadius.all(Radius.circular(10.0))),
                    child: Padding(
                        padding: const EdgeInsets.only(left: 18.0, right: 18.0),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              SizedBox(
                                height: 20.0,
                              ),
                              Align(
                                child: Text(
                                  "Follow Us",
                                  style: Theme.of(context).textTheme.headline5,
                                ),
                              ),
                              SizedBox(
                                height: 10.0,
                              ),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Image.network(
                                      'https://res.cloudinary.com/dezkbyau1/image/upload/v1623712836/icons/socail%20media/app/in_qzbbvs.png',
                                      height: 50,
                                      width: 50),
                                  Image.network(
                                      'https://res.cloudinary.com/dezkbyau1/image/upload/v1623712836/icons/socail%20media/app/insta_giu3mp.png',
                                      height: 50,
                                      width: 50),
                                  Image.network(
                                      'https://res.cloudinary.com/dezkbyau1/image/upload/v1623712836/icons/socail%20media/app/tw_gpn3fg.png',
                                      height: 50,
                                      width: 50),
                                  Image.network(
                                      'https://res.cloudinary.com/dezkbyau1/image/upload/v1623712836/icons/socail%20media/app/you_r7suzy.png',
                                      height: 50,
                                      width: 50),
                                  Image.network(
                                      'https://res.cloudinary.com/dezkbyau1/image/upload/v1623712835/icons/socail%20media/app/face_xjorac.png',
                                      height: 50,
                                      width: 50),
                                ],
                              ),
                              SizedBox(
                                height: 20.0,
                              ),
                            ]))),


                SizedBox(
                  height: 20.0,
                ),
              ],
            ),
          ),
        ],
      )),
    );
  }


  _launchURL(String url) async {
      await launch('mailto:' + url);
  }
  _saveBtn(BuildContext context) {
    if (!_formKey.currentState.validate()) return;

    final event = new SaveContactUsEvent(model);
    final bloc = BlocProvider.of<ContactUsBloc>(context);
    bloc.add(event);
  }
}
