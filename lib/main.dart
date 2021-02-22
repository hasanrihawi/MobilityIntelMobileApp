import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'config/routes/routes.dart';
import 'config/routes/routes_config.dart';
import 'config/themes/bloc/theme_bloc.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  // This widget is the root of your application.
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  _MyAppState() {
    final router = FluroRouter();
    Routes.configureRoutes(router);
    Application.router = router;
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    /// To set orientation always portrait
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return BlocProvider(
      create: (context) => ThemeBloc(),
      child: BlocBuilder<ThemeBloc, ThemeInitial>(
        builder: (context, state) {
          return MaterialApp(
            title: 'Mobility Intel',
            theme: state.themeData,
            debugShowCheckedModeBanner: false,
            onGenerateRoute: Application.router.generator,
            //home: SplashScreen(),
          );
        },
      ),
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
