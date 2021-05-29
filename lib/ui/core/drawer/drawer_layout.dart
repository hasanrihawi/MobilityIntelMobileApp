import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/config/themes/bloc/theme_bloc.dart';
import 'package:MobilityIntelMobileApp/config/themes/theme_config.dart';
import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/constants/assest_path.dart';
import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/bloc/authentication_bloc.dart';
import 'package:MobilityIntelMobileApp/utils/icons/app_custom_icons.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DrawerLayout extends StatefulWidget {
  @override
  _DrawerLayoutState createState() => _DrawerLayoutState();
}

class _DrawerLayoutState extends State<DrawerLayout> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
        child: Container(
      color: Theme.of(context).canvasColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Stack(
            children: <Widget>[
              Container(
                height: 180.0,
                width: 250.0,
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.only(bottomRight: Radius.circular(350.0)),
                  gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      tileMode: TileMode.repeated,
                      colors: [
                        Theme.of(context).backgroundColor.withOpacity(0.8),
                        Theme.of(context).backgroundColor.withOpacity(0.8),
                      ]),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30.0, left: 20.0),
                child: Container(
                  height: 100.0,
                  width: 160.0,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(AssetPath.logo2),
                          fit: BoxFit.fitWidth)),
                ),
              ),
            ],
          ),
          Flexible(
            child: new ListView(
              children: <Widget>[
                BlocBuilder<ThemeBloc, ThemeState>(
                  builder: (context, state) {
                    return FutureBuilder<String>(
                        future: getCurrentTheme(),
                        builder: (context, snapshot) {
                          return InkWell(
                            onTap: () {
                              if (state.themeEnum == ThemeEnum.light) {
                                BlocProvider.of<ThemeBloc>(context)
                                    .add(ThemeChanged(theme: ThemeEnum.dark));
                              } else {
                                BlocProvider.of<ThemeBloc>(context)
                                    .add(ThemeChanged(theme: ThemeEnum.light));
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  left: 15.0, right: 15.0, top: 10, bottom: 10),
                              child: Container(
                                height: 100.0,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10.0)),
                                    image: DecorationImage(
                                        image: AssetImage(
                                            getImageFromState2(snapshot)),
                                        fit: BoxFit.fitWidth)),
                              ),
                            ),
                          );
                        });
                  },
                ),
                InkWell(
                    onTap: () {
                      Application.router
                          .navigateTo(context, Routes.networkingProfile);
                    },
                    child: itemDrawer(
                        AppCustomIcons.profile, 25.0, "Profile", context)),
                InkWell(
                    onTap: () {
                      Application.router
                          .navigateTo(context, Routes.accountInfo);
                    },
                    child: itemDrawer(CupertinoIcons.info_circle_fill, 25.0,
                        "Account Info", context)),
                InkWell(
                    onTap: () {
<<<<<<< HEAD
                      // iPhone_7_PLUS

                      Application.router.navigateTo(
                          context,
                          Routes.hashTag
                              .replaceFirst(":tagName", "iPhone_6_Plus"));

                      // Application.router.navigateTo(
                      //     context,
                      //     Routes.productDetails.replaceFirst(":referenceId",
                      //         "11a200ab-53b5-4690-8827-2f015e794fce"));
                    },
                    child: itemDrawer(
                        AppCustomIcons.contactus, 25.0, "Contact Us", context)),
                InkWell(
                    onTap: () {
                      Application.router.navigateTo(context, Routes.watchList);
                    },
                    child: itemDrawer(
                        AppCustomIcons.rateus, 15.0, "Rate Us", context)),
                InkWell(
                    onTap: () {},
                    child: itemDrawer(AppCustomIcons.changepassword, 25.0,
                        "Change Password", context)),
                InkWell(
                    onTap: () {
=======
>>>>>>> 978f0ab61a5056e204322a14c2060d33e8db44be
                      BlocProvider.of<AuthenticationBloc>(context)
                          .add(LoggedOut());
                    },
                    child: itemDrawer(
                        AppCustomIcons.logout, 25.0, "Log Out", context)),
                SizedBox(
                  height: 3.0,
                )
              ],
            ),
          ),
          //
        ],
      ),
    ));
  }

  Future<String> getCurrentTheme() async {
    Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    final currentTheme = prefs.getString(AppConstants.appUserSelectedTheme);
    if (currentTheme == null) return ThemeEnum.dark.toString();
    return currentTheme;
  }

  String getImageFromState(ThemeEnum themeEnum) {
    if (themeEnum == ThemeEnum.dark)
      return AssetPath.lightMode;
    else
      return AssetPath.darkMode;
  }

  String getImageFromState2(AsyncSnapshot<String> snapshot) {
    if (snapshot.data == ThemeEnum.dark.toString())
      return AssetPath.lightMode;
    else
      return AssetPath.darkMode;
  }
}

Widget itemDrawer(
    IconData icon, double iconSize, String txt, BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(top: 20.0, left: 20.0),
    child: Row(
      children: <Widget>[
        Container(
          width: 25,
          child: Icon(
            icon,
            size: iconSize,
            color: Theme.of(context).accentColor,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Text(
                txt,
                style: TextStyle(
                    color: Theme.of(context).textSelectionColor,
                    fontSize: 15.5),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
              )
            ],
          ),
        )
      ],
    ),
  );
}
