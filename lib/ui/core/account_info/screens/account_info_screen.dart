import 'dart:io';

import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/ui/core/account_info/bloc/account_info_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/flatRoundedButton.dart';
import 'package:MobilityIntelMobileApp/utils/Mixins/validation_mixins.dart';
import 'package:MobilityIntelMobileApp/utils/services/analytics_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_sparkline/flutter_sparkline.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shimmer/shimmer.dart';

class AccountInfoScreen extends StatefulWidget {
  @override
  _AccountInfoScreenState createState() => _AccountInfoScreenState();
}

class _AccountInfoScreenState extends State<AccountInfoScreen> {
  Profile model = Profile();
  final picker = ImagePicker();
  File _image;
  bool isSaving = false, isUploading = false;
  final _formKey = GlobalKey<FormState>();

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
          isSaving = false;
          isUploading = false;

          if (state is AccountInfoSuccessUpload) {
            model.imageUrl = state.newImageUrl;
          } else if (state is AccountInfoLoaded) {
            fill(state.payload);
          } else if (state is AccountInfoLoading) {
          } else if (state is AccountInfoSaving) {
            isSaving = true;
          } else if (state is AccountInfoUploading) {
            isUploading = true;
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
              padding: const EdgeInsets.only(top: 12.0, left: 10.0),
              child: Column(
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.only(left: 12.0),
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context).canvasColor,
                    ),
                  ),
                ],
              ),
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

  _buildImageAvatar(BuildContext context) {
    if (isUploading)
      return Container(
        decoration: BoxDecoration(
            color: Theme.of(context).canvasColor,
            borderRadius: BorderRadius.circular(95)),
        width: 190,
        height: 190,
        child:
            SizedBox(width: 10, height: 10, child: CircularProgressIndicator()),
      );
    else if (model != null &&
        model.imageUrl != null &&
        model.imageUrl.isNotEmpty)
      return ClipRRect(
        borderRadius: BorderRadius.circular(95),
        child: Image.network(
          model.imageUrlFullSize,
          //loadingBuilder: (c) => CircularProgressIndicator(),
          width: 190,
          height: 190,
          fit: BoxFit.fitHeight,
        ),
      );
    else
      return Container(
        decoration: BoxDecoration(
            color: Theme.of(context).dividerColor,
            borderRadius: BorderRadius.circular(95)),
        width: 190,
        height: 190,
        child: Icon(
          Icons.camera_alt,
          size: 80,
          color: Theme.of(context).accentColor,
        ),
      );
  }

  _buildBody(BuildContext context, AccountInfoState state) {
    if (state is AccountInfoLoading) return _buildShimmerBody(context);
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: <Widget>[
              SizedBox(
                height: 10.0,
              ),

              ///Avatar
              Center(
                child: GestureDetector(
                  onTap: () {
                    _showPicker(context);
                  },
                  child: CircleAvatar(
                      radius: 100,
                      backgroundColor: Theme.of(context).dividerColor,
                      child: _buildImageAvatar(context)),
                ),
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
                        autovalidateMode: AutovalidateMode.always,
                        validator: (input) => input.isEmpty ? "Required" : null,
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
                        enabled: false,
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
                      Text("Year Established"),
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
                      Text("EIN/VAT Number"),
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
                              value: value,
                              child: new Text(value.friendlyName));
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
                            hintText:
                                "ex: 234 Brickyard Road Cerritos, CA 90703",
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
                  _saveBtn(context);
                }, isLoading: isSaving),
              ),

              SizedBox(
                height: 20.0,
              ),
            ],
          ),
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

  _imgFromCamera(BuildContext context) async {
    final pickedFile = await picker.getImage(
        source: ImageSource.camera,
        imageQuality: 50,
        preferredCameraDevice: CameraDevice.front);

    if (pickedFile != null) {
      _image = File(pickedFile.path);
      _uploadImage(context);
    }
  }

  _imgFromGallery(BuildContext context) async {
    final pickedFile = await picker.getImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      _image = File(pickedFile.path);
      _uploadImage(context);
    }
  }

  _showPicker(BuildContext context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Container(
              child: new Wrap(
                children: <Widget>[
                  new ListTile(
                      leading: new Icon(
                        Icons.photo_library,
                        color: Theme.of(context).accentColor,
                      ),
                      title: new Text('Gallery'),
                      onTap: () {
                        _imgFromGallery(context);
                        Navigator.of(context).pop();
                      }),
                  new ListTile(
                    leading: new Icon(Icons.photo_camera,
                        color: Theme.of(context).accentColor),
                    title: new Text('Camera'),
                    onTap: () {
                      _imgFromCamera(context);
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
          );
        });
  }

  _uploadImage(BuildContext context) {
    final event = new UploadImageAccountInfoEvent(_image);
    final bloc = BlocProvider.of<AccountInfoBloc>(context);
    bloc.add(event);
  }

  _saveBtn(BuildContext context) {
    if (!_formKey.currentState.validate()) return;

    final event = new SaveAccountInfoEvent(model);
    final bloc = BlocProvider.of<AccountInfoBloc>(context);
    bloc.add(event);
  }
}
