import 'package:MobilityIntelMobileApp/ui/views/business_profile/bloc/business_profile_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/business_profile/screens/business_profile_form_page.dart';
import 'package:MobilityIntelMobileApp/ui/views/business_profile/screens/business_profile_loading_page.dart';
import 'package:MobilityIntelMobileApp/ui/views/business_profile/screens/business_profile_not_found_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import 'waveBody.dart';

class BusinessProfileScreen extends StatefulWidget {
  final String businessName;

  const BusinessProfileScreen({Key key, this.businessName}) : super(key: key);

  @override
  _BusinessProfileScreenState createState() => _BusinessProfileScreenState();
}

class _BusinessProfileScreenState extends State<BusinessProfileScreen> {
  String title = "Loading...";
  String subTitle = "please wait a second";
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BusinessProfileBloc(widget.businessName),
      child: BlocConsumer<BusinessProfileBloc, BusinessProfileState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is BusinessProfileLoaded) {
            title = state.model.name;
            var date = state.model.createdDate;
            subTitle =
                "Member Sinse ${date.month.toString()} ${date.year.toString()} ";
          } else if (state is BusinessProfileNotFound) {
            title = "Not Found";
          } else if (state is BusinessProfileLoaded) {
            title = state.model.name;
          } else if (state is BusinessProfileError) {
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

  Widget _buildScaffold(BuildContext context, BusinessProfileState state) {
    return Scaffold(
      body: _buildBody(context, state),
    );
  }

  _buildBody(BuildContext context, BusinessProfileState state) {
    Widget page = BusinessProfileNotFoundPage();

    if (state is BusinessProfileLoading)
      page = BusinessProfileLoadingPage();
    else if (state is BusinessProfileLoaded)
      page = BusinessProfileFormPage(state.model);
    else if (state is BusinessProfileNotFound)
      page = BusinessProfileNotFoundPage();
    else
      page = BusinessProfileNotFoundPage();

    return Container(
      child: ListView(
        children: [_header(context), page],
      ),
    );
  }

  _header(BuildContext context) {
    Size size = Size(MediaQuery.of(context).size.width, 200.0);
    return Column(
      children: <Widget>[
        Stack(
          children: <Widget>[
            ///
            /// Create wave header
            ///
            waveBody(
                title: title,
                subTitle: subTitle,
                size: size,
                xOffset: 0,
                yOffset: 0,
                color: Colors.red),
            Opacity(
              opacity: 0.9,
              child: waveBody(
                title: title,
                subTitle: subTitle,
                size: size,
                xOffset: 60,
                yOffset: 10,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
