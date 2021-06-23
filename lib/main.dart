import 'dart:io';

import 'package:MobilityIntelMobileApp/ui/core/auth/authentication/bloc/authentication_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/core/chat/register.dart';
import 'package:MobilityIntelMobileApp/ui/core/encryption/end2EndEncryption.dart';
import 'package:MobilityIntelMobileApp/ui/core/register-services.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/bloc/chatUsers_bloc/chatUsers_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/chatService.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/firebaseChatListInstance.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/localChatList.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/localChatService.dart';
import 'package:MobilityIntelMobileApp/utils/services/navigation_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:firebase_core/firebase_core.dart';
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

void main() {
  setupLocator();
  HttpOverrides.global = new MyHttpOverrides();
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
    await clearCache();

    UserService userService = new UserService();
    var user = await userService.getUser(force: true);
    LocalChatList localchatEvents = new LocalChatList();
    localchatEvents.run(user.referenceId);

    End2EndEncryption initLocalPrivateKey = new End2EndEncryption();
    initLocalPrivateKey.init();
    Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    final currentTheme = prefs.getString(AppConstants.appUserSelectedTheme);
    if (currentTheme == null) return ThemeEnum.dark.toString();
    return currentTheme;
  }

  Future<void> clearCache() async {
    ChatService chatSer = new ChatService();
    await chatSer.resetConversationId();

    LocalChatService chatService = new LocalChatService();
    await chatService.clearMessages();
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
