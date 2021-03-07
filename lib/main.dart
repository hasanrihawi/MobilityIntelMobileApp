import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/bloc/authentication_bloc.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'config/routes/routes.dart';
import 'config/routes/routes_config.dart';
import 'config/themes/bloc/theme_bloc.dart';
import 'config/themes/theme_config.dart';
import 'constants/app_constants.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<ThemeBloc>(
          create: (BuildContext context) => ThemeBloc(),
        ),
        BlocProvider<AuthenticationBloc>(
          create: (BuildContext context) => AuthenticationBloc(),
        )
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  // This widget is the root of your application.
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  AuthenticationBloc authenticationBloc;
  _MyAppState() {
    final router = FluroRouter();
    Routes.configureRoutes(router);
    Application.router = router;
  }

  @override
  void initState() {
    authenticationBloc = AuthenticationBloc();
    authenticationBloc.add(AppStarted());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    /// To set orientation always portrait
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    AuthenticationBloc authBloc;
    authBloc = BlocProvider.of<AuthenticationBloc>(context);
    //  authBloc.add(LoggedOut());
    authBloc.add(AppStarted());

    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return FutureBuilder<String>(
            future: getCurrentTheme(),
            builder: (context, snapshot) {
              return MaterialApp(
                title: 'Mobility Intel',
                theme: state.themeData,
                debugShowCheckedModeBanner: false,
                builder: EasyLoading.init(),
                onGenerateRoute: Application.router.generator,
                //home: SplashScreen(),
              );
            });
      },
    );
  }

  Future<String> getCurrentTheme() async {
    Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    final currentTheme = prefs.getString(AppConstants.appUserSelectedTheme);
    if (currentTheme == null) return ThemeEnum.dark.toString();
    return currentTheme;
  }
}
