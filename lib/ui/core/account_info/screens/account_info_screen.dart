import 'dart:io';

import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/ui/core/account_info/bloc/account_info_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/flatRoundedButton.dart';
import 'package:MobilityIntelMobileApp/utils/Mixins/validation_mixins.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:rxdart/rxdart.dart';

class AccountInfoScreen extends StatefulWidget {
  @override
  _AccountInfoScreenState createState() => _AccountInfoScreenState();
}

class _AccountInfoScreenState extends State<AccountInfoScreen> {
  Profile model = Profile();
  var fullNameController = TextEditingController();
  var emailController = TextEditingController();
  var businessNameController = TextEditingController();
  var websiteController = TextEditingController();
  var yearEstablishController = TextEditingController();
  var einOrVatNumberController = TextEditingController();
  var countryController = TextEditingController();
  var stateController = TextEditingController();
  var cityController = TextEditingController();
  var zipController = TextEditingController();
  var addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AccountInfoBloc(),
      child: BlocConsumer<AccountInfoBloc, AccountInfoState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is AccountInfoLoaded) {
            fill(state.payload);
            // setState(() {
            //   model = state.payload;
            // });
            //model = state.payload;
          } else if (state is AccountInfoLoading) {
            EasyLoading.show(
                status: 'loading...', maskType: EasyLoadingMaskType.black);
          } else if (state is AccountInfoSuccess) {
            EasyLoading.showSuccess('Profile has been saved',
                duration: Duration(seconds: 2));
            Application.router.pop(context);
          } else if (state is AccountInfoError) {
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

  Widget _buildScaffold(BuildContext context, AccountInfoState state) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        brightness: Brightness.dark,
        centerTitle: true,
        title: Text(
          "Account Info",
          style: TextStyle(color: Theme.of(context).textSelectionColor),
        ),
        iconTheme: IconThemeData(color: Theme.of(context).textSelectionColor),
        elevation: 0.0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: _buildBody(context),
    );
  }

  _buildBody(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: <Widget>[
            SizedBox(
              height: 10.0,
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
                        "Personal Info",
                        style: Theme.of(context).textTheme.headline5,
                      ),
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    Text("Full Name"),
                    TextFormField(
                      controller: fullNameController,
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
                    Text("Email"),
                    TextFormField(
                      controller: emailController,
                      autovalidateMode: AutovalidateMode.always,
                      onChanged: (text) {
                        setState(() {
                          model.email = text;
                        });
                      },
                      validator: (input) => isEmailValid(input) || input.isEmpty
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
                  ],
                ),
              ),
            ),

            SizedBox(
              height: 10.0,
            ),

            ///Business Info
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
                        "Business Info",
                        style: Theme.of(context).textTheme.headline5,
                      ),
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    Text("Business Name"),
                    TextFormField(
                      controller: businessNameController,
                      onChanged: (text) {
                        setState(() {
                          model.businessName = text;
                        });
                      },
                      decoration: InputDecoration(
                          hintText: "ex: Tesla",
                          hintStyle: TextStyle(fontSize: 15.0)),
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Text("Website"),
                    TextFormField(
                      controller: websiteController,
                      autovalidateMode: AutovalidateMode.always,
                      onChanged: (text) {
                        setState(() {
                          model.website = text;
                        });
                      },
                      validator: (input) =>
                          isWebsiteValid(input) || input.isEmpty
                              ? null
                              : "Not valid",
                      keyboardType: TextInputType.url,
                      decoration: InputDecoration(
                          hintText: "ex: website.com",
                          hintStyle: TextStyle(fontSize: 15.0)),
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Text("Establish Year"),
                    TextFormField(
                      controller: yearEstablishController,
                      autovalidateMode: AutovalidateMode.always,
                      keyboardType: TextInputType.number,
                      onChanged: (text) {
                        setState(() {
                          model.yearEstablish = int.parse(text);
                        });
                      },
                      validator: (input) =>
                          isYearEstablishValid(input) ? null : "Not valid",
                      decoration: InputDecoration(
                          hintText: "ex: 1990",
                          hintStyle: TextStyle(fontSize: 15.0)),
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Text("EIN/Vat Number"),
                    TextFormField(
                      controller: einOrVatNumberController,
                      decoration: InputDecoration(
                          hintText: "ex: ZZ99999999",
                          hintStyle: TextStyle(fontSize: 15.0)),
                      onChanged: (text) {
                        setState(() {
                          model.einOrVatNumber = text;
                        });
                      },
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Text("Business Field"),
                    new DropdownButton<BusinessFieldEnum>(
                      items: BusinessFieldEnum.values
                          .map((BusinessFieldEnum value) {
                        return new DropdownMenuItem<BusinessFieldEnum>(
                          value: value,
                          child: new Text(value.friendlyName),
                        );
                      }).toList(),
                      value: model.businessField,
                      isExpanded: true,
                      onChanged: (newValue) {
                        setState(() {
                          model.businessField = newValue;
                        });
                      },
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Text("Ownership Type"),
                    new DropdownButton<OwnershipTypeEnum>(
                      items: OwnershipTypeEnum.values
                          .map((OwnershipTypeEnum value) {
                        return new DropdownMenuItem<OwnershipTypeEnum>(
                            value: value, child: new Text(value.friendlyName));
                      }).toList(),
                      value: model.ownershipType,
                      isExpanded: true,
                      onChanged: (newValue) {
                        setState(() {
                          model.ownershipType = newValue;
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

            ///Business Address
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
                        "Business Address",
                        style: Theme.of(context).textTheme.headline5,
                      ),
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    Text("Country"),
                    TextFormField(
                      decoration: InputDecoration(
                          hintText: "ex: USA",
                          hintStyle: TextStyle(fontSize: 15.0)),
                      controller: countryController,
                      onChanged: (text) {
                        setState(() {
                          model.country = text;
                        });
                      },
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Text("State"),
                    TextFormField(
                      decoration: InputDecoration(
                          hintText: "ex:  California",
                          hintStyle: TextStyle(fontSize: 15.0)),
                      onChanged: (text) {
                        setState(() {
                          model.state = text;
                        });
                      },
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Text("City"),
                    TextFormField(
                      controller: cityController,
                      decoration: InputDecoration(
                          hintText: "ex: Los Angeles",
                          hintStyle: TextStyle(fontSize: 15.0)),
                      onChanged: (text) {
                        setState(() {
                          model.city = text;
                        });
                      },
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Text("Zip Code"),
                    TextFormField(
                      controller: zipController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                          hintText: "ex: 90703",
                          hintStyle: TextStyle(fontSize: 15.0)),
                      onChanged: (text) {
                        setState(() {
                          model.zip = text;
                        });
                      },
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Text("Address"),
                    TextFormField(
                      controller: addressController,
                      keyboardType: TextInputType.multiline,
                      maxLines: 3,
                      decoration: InputDecoration(
                          hintText: "ex: 234 Brickyard Road Cerritos, CA 90703",
                          hintStyle: TextStyle(fontSize: 15.0)),
                      onChanged: (text) {
                        setState(() {
                          model.address = text;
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
              child: flatRoundedButton("Save", Theme.of(context).canvasColor,
                  Theme.of(context).accentColor, 300, 57, 24, () {
                saveBtn(context);
              }),
            ),

            SizedBox(
              height: 20.0,
            ),
          ],
        ),
      ),
    );
  }

  void fill(Profile profile) {
    model = profile;
    fullNameController.text = model.fullName;
    emailController.text = model.email;
    businessNameController.text = model.businessName;
    websiteController.text = model.website;
    yearEstablishController.text = model.yearEstablish.toString();
    einOrVatNumberController.text = model.einOrVatNumber;
    countryController.text = model.country;
    cityController.text = model.city;
    zipController.text = model.zip;
    addressController.text = model.address;
  }

  // _imgFromCamera() async {
  //   File image = await ImagePicker.pickImage(
  //       source: ImageSource.camera, imageQuality: 50);

  //   setState(() {
  //     _image = image;
  //   });
  // }

  // _imgFromGallery() async {
  //   File image = await ImagePicker.pickImage(
  //       source: ImageSource.gallery, imageQuality: 50);

  //   setState(() {
  //     _image = image;
  //   });
  // }

  // void _showPicker(context) {
  //   showModalBottomSheet(
  //       context: context,
  //       builder: (BuildContext bc) {
  //         return SafeArea(
  //           child: Container(
  //             child: new Wrap(
  //               children: <Widget>[
  //                 new ListTile(
  //                     leading: new Icon(Icons.photo_library),
  //                     title: new Text('Photo Library'),
  //                     onTap: () {
  //                       _imgFromGallery();
  //                       Navigator.of(context).pop();
  //                     }),
  //                 new ListTile(
  //                   leading: new Icon(Icons.photo_camera),
  //                   title: new Text('Camera'),
  //                   onTap: () {
  //                     _imgFromCamera();
  //                     Navigator.of(context).pop();
  //                   },
  //                 ),
  //               ],
  //             ),
  //           ),
  //         );
  //       });
  // }

  void saveBtn(BuildContext context) {
    final event = new SaveAccountInfoEvent(model);
    final bloc = BlocProvider.of<AccountInfoBloc>(context);
    bloc.add(event);
  }
}
