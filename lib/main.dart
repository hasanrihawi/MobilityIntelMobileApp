import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/bloc/authentication_bloc.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'config/routes/routes.dart';
import 'config/routes/routes_config.dart';
import 'config/themes/bloc/theme_bloc.dart';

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
    // authBloc.add(LoggedOut());
    authBloc.add(AppStarted());

    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return MaterialApp(
          title: 'Mobility Intel',
          theme: state.themeData,
          debugShowCheckedModeBanner: false,
          onGenerateRoute: Application.router.generator,
          //home: SplashScreen(),
        );
      },
    );

    /// StreamBuilder for themeBloc
    // return StreamBuilder<ThemeData>(
    //   initialData: ApplicationTheme.getDarkTheme().data,
    //   stream: _themeBloc.themeDataStream,
    //   builder: (BuildContext context, AsyncSnapshot<ThemeData> snapshot) {
    //     return MaterialApp(
    //       title: 'Mobility Intel',
    //       theme: snapshot.data,
    //       debugShowCheckedModeBanner: false,
    //       onGenerateRoute: Application.router.generator,
    //       //home: SplashScreen(),
    //     );
    //   },
    // );
  }
}
