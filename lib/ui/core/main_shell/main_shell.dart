import 'package:MobilityIntelMobileApp/ui/core/chat/chat.dart';
import 'package:MobilityIntelMobileApp/ui/core/drawer/drawer_layout.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Model/ChatModel.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Pages/ChatPage.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Screens/Homescreen.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Screens/LoginScreen.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/main_chats.dart';
import 'package:MobilityIntelMobileApp/ui/views/dashboard/screens/dashBoard.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/networking.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/post.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/screens/pricingScreen.dart';
import 'package:MobilityIntelMobileApp/ui/views/under_construction.dart';
import 'package:MobilityIntelMobileApp/utils/icons/app_custom_icons.dart';
import 'package:flutter/material.dart';

import 'custom_nav_bar.dart';

class MainShell extends StatefulWidget {
  ///
  /// Function themeBloc for get data theme from main.dart for double theme dark and white theme
  ///
  MainShell();

  BottomNavBarState createState() => BottomNavBarState();
}

class BottomNavBarState extends State<MainShell> {
  BottomNavBarState();
  ChatModel sourceChat;
  List<ChatModel> chatmodels = [
    ChatModel(
      name: "Dev Stack",
      isGroup: false,
      currentMessage: "Hi Everyone",
      time: "4:00",
      icon: "person.svg",
      id: 1,
    ),
    ChatModel(
      name: "Kishor",
      isGroup: false,
      currentMessage: "Hi Kishor",
      time: "13:00",
      icon: "person.svg",
      id: 2,
    ),

    ChatModel(
      name: "Collins",
      isGroup: false,
      currentMessage: "Hi Dev Stack",
      time: "8:00",
      icon: "person.svg",
      id: 3,
    ),

    ChatModel(
      name: "Balram Rathore",
      isGroup: false,
      currentMessage: "Hi Dev Stack",
      time: "2:00",
      icon: "person.svg",
      id: 4,
    ),

    // ChatModel(
    //   name: "NodeJs Group",
    //   isGroup: true,
    //   currentMessage: "New NodejS Post",
    //   time: "2:00",
    //   icon: "group.svg",
    // ),
  ];
  int currentIndex = 0;
  bool _color = true;
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  Widget callPage(int current) {
    switch (current) {
      case 0:
        return DashBoard();
        break;
      case 1:
        return Networking();
        break;
      case 2:
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(builder: (context) => Post()),
        // );
        return PricingScreen();

        break;
      case 3:
        return FullScreenImage();

        // return MainChats();
        // return Homescreen(
        //   chatmodels: chatmodels,
        //   sourchat: sourceChat,
        // );
        //
        //return new news();
        break;
      case 4:
        //return new setting();
        break;
      default:
        return new DashBoard();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: callPage(currentIndex),
      key: _scaffoldKey,
      drawer: DrawerLayout(),
      bottomNavigationBar: BottomNavigationDotBar(
          // Usar -> "BottomNavigationDotBar"
          color: Theme.of(context).hintColor,
          items: <BottomNavigationDotBarItem>[
            BottomNavigationDotBarItem(
                colorIcon: Theme.of(context).bottomAppBarColor,
                icon: AppCustomIcons.home,
                onTap: () {
                  setState(() {
                    currentIndex = 0;
                  });
                }),
            BottomNavigationDotBarItem(
                colorIcon: Theme.of(context).bottomAppBarColor,
                icon: AppCustomIcons.networking,
                onTap: () {
                  setState(() {
                    currentIndex = 1;
                  });
                }),
            BottomNavigationDotBarItem(
                colorIcon: Theme.of(context).bottomAppBarColor,
                icon: AppCustomIcons.pricing,
                onTap: () {
                  setState(() {
                    currentIndex = 2;
                  });
                }),
            BottomNavigationDotBarItem(
                colorIcon: Theme.of(context).bottomAppBarColor,
                icon: AppCustomIcons.watchlist,
                onTap: () {
                  setState(() {
                    currentIndex = 3;
                  });
                }),
            BottomNavigationDotBarItem(
                colorIcon: Theme.of(context).bottomAppBarColor,
                icon: AppCustomIcons.settings,
                onTap: () {
                  setState(() {
                    _scaffoldKey.currentState.openDrawer();
                  });
                }),
          ]),
    );
  }
}
