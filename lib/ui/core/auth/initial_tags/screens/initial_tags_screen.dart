import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/constants/assest_path.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/initial_tags/bloc/initial_tags_bloc_public.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/initial_tags/model/option.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/flatRoundedButton.dart';
import 'package:MobilityIntelMobileApp/utils/ui/app_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class InitialTagsScreen extends StatefulWidget {
  @override
  _InitialTagsScreenState createState() => _InitialTagsScreenState();
}

class _InitialTagsScreenState extends State<InitialTagsScreen> {
  List<Option> brandList = new List<Option>();
  List<Option> categoryList = new List<Option>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => InitialTagsBloc(InitialTagsInitial()),
      child: BlocConsumer<InitialTagsBloc, InitialTagsState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is InitialTagsOptionsLoaded) {
            brandList = state.brands;
            categoryList = state.categories;
          } else if (state is InitialTagsLoading) {
            // EasyLoading.show(
            //     status: 'loading...', maskType: EasyLoadingMaskType.black);
          } else if (state is InitialTagsSubmited) {
            EasyLoading.showSuccess('Profile has been completed',
                duration: Duration(seconds: 3));

            Application.router.navigateTo(context, Routes.shell);
          } else if (state is InitialTagsError) {
            showErrorDialog(context, state.errorMessage);
          } else if (state is InitialTagsError) {
            showErrorDialog(context, state.errorMessage);
          }
        },
        builder: (context, state) {
          return _buildScreen(context);
        },
      ),
    );
  }

  Widget _buildScreen(BuildContext context) {
    return Form(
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
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      ///
                      /// Set image in top
                      ///
                      Padding(
                        padding: const EdgeInsets.only(top: 25, left: 28),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Image.asset(
                              AssetPath.logo2,
                              width: 156,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(
                        height: 20.0,
                      ),

                      ///
                      ///What is your business interest?
                      ///
                      Padding(
                        padding: EdgeInsets.only(left: 25, right: 0.0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "What is your business interest?",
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
                        height: 10.0,
                      ),

                      ///
                      ///Category Options
                      ///
                      Padding(
                        padding: const EdgeInsets.only(left: 25.0, right: 20.0),
                        child: Column(
                          children: <Widget>[
                            _buildCategoryOptions(context, categoryList),
                          ],
                        ),
                      ),

                      SizedBox(
                        height: 25.0,
                      ),

                      ///
                      ///Any spicific brand?
                      ///
                      Padding(
                        padding: EdgeInsets.only(left: 25, right: 0.0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Any spicific brand?",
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
                        height: 10.0,
                      ),

                      ///
                      ///Brands Options
                      ///
                      Padding(
                        padding: const EdgeInsets.only(left: 25.0, right: 20.0),
                        child: Column(
                          children: <Widget>[
                            _buildCategoryOptions(context, brandList),
                          ],
                        ),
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
                                        "Compleate",
                                        Theme.of(context).canvasColor,
                                        Theme.of(context).accentColor,
                                        300,
                                        57,
                                        24, () {
                                      completeBtn(context);
                                    })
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

  void completeBtn(BuildContext context) {
    if (!categoryList.any((element) => element.selected)) {
      EasyLoading.showToast("Please select any business interest",
          duration: Duration(seconds: 2));
      return;
    }

    if (!brandList.any((element) => element.selected)) {
      EasyLoading.showToast("Please select any brand",
          duration: Duration(seconds: 2));
      return;
    }

    List<String> finalList = new List<String>();

    categoryList.where((e) => e.selected).forEach((e) => finalList.add(e.name));
    brandList.where((e) => e.selected).forEach((e) => finalList.add(e.name));
    final event = new InitialTagsSubmit(finalList);
    final bloc = BlocProvider.of<InitialTagsBloc>(context);
    bloc.add(event);
  }

  Widget _buildCategoryOptions(BuildContext context, List<Option> list) {
    if (list.isEmpty) return Column(children: [CircularProgressIndicator()]);

    return Wrap(
      spacing: 3.0,
      children: List<Widget>.generate(list.length, (int index) {
        return FilterChip(
          disabledColor: Colors.green,
          selectedColor: Colors.green,
          selected: list[index].selected,
          label: Text(
            list[index].name,
          ),
          onSelected: (bool value) {
            setState(() {
              list[index].selected = value;
            });
          },
        );
      }),
    );
  }
}
