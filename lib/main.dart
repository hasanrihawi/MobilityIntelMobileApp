import 'dart:async';
import 'dart:io';

import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/bloc/authentication_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/core/register-services.dart';
import 'package:MobilityIntelMobileApp/utils/services/analytics_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/logging_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/navigation_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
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
import 'package:flutter_mentions/flutter_mentions.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = new MyHttpOverrides();
  await Firebase.initializeApp();
  setupLogging();

  runZonedGuarded<Future<void>>(() async {
    setupLocator();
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
  }, FirebaseCrashlytics.instance.recordError);
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

class MyApp extends StatefulWidget {
  // This widget is the root of your application.
  //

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
    super.initState();
  }

  // static FirebaseAnalytics analytics = FirebaseAnalytics();
  // static FirebaseAnalyticsObserver observer =
  //     FirebaseAnalyticsObserver(analytics: analytics);

  @override
  Widget build(BuildContext context) {
    /// To set orientation always portrait
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    //force logout
    // BlocProvider.of<AuthenticationBloc>(context).add(LoggedOut());

    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return FutureBuilder<String>(
            future: getCurrentTheme(),
            builder: (context, snapshot) {
              return MaterialApp(
                navigatorObservers: [
                  FirebaseAnalyticsObserver(
                      analytics: AnalyticsService().analytics),
                ],
                title: 'Mobility Intel',
                theme: state.themeData,
                navigatorKey: locator<NavigationService>().navigatorKey,
                debugShowCheckedModeBanner: false,
                builder: EasyLoading.init(
                    builder: (_, child) => Portal(child: child)),
                onGenerateRoute: Application.router.generator,

                //home: SplashScreen(),
              );
            });
      },
    );
  }

  Future<String> getCurrentTheme() async {
    await Firebase.initializeApp();
    Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    final currentTheme = prefs.getString(AppConstants.appUserSelectedTheme);
    if (currentTheme == null) return ThemeEnum.dark.toString();
    return currentTheme;
  }
}
