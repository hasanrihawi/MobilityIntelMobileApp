import 'package:MobilityIntelMobileApp/ui/core/chat/register.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Model/ChatModel.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Pages/ChatPage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
// import 'package:pubnub/pubnub.dart';

class Homescreen extends StatefulWidget {
  Homescreen({Key key, this.chatmodels, this.sourchat}) : super(key: key);
  final List<ChatModel> chatmodels;
  final ChatModel sourchat;

  @override
  _HomescreenState createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen>
    with SingleTickerProviderStateMixin {
  TabController _controller;
  // Channel myChannel;
  int _limit = 20;
  int _limitIncrement = 20;
  @override
  void initState() {
    super.initState();
    // var subscriptionPub = ChatRegistration.pubnub;
    // var subscription = subscriptionPub.subscribe(channels: {'test'});

    // subscription.messages.listen((message) {
    // print(message.originalMessage);
    // });
    _controller = TabController(length: 1, vsync: this, initialIndex: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Business Connect",
          style: TextStyle(
              color: Theme.of(context).textSelectionColor,
              fontSize: 30,
              fontWeight: FontWeight.w100),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () async {
              // var rr = await ChatRegistration.pubnub
              //     .publish('test', {'message': 'My message!'});
            },
            color: Theme.of(context).textSelectionColor,
          ),
          PopupMenuButton<String>(
            icon: Icon(Icons.menu, color: Theme.of(context).textSelectionColor),
            onSelected: (value) {
              print(value);
            },
            itemBuilder: (BuildContext contesxt) {
              return [
                PopupMenuItem(
                  child: Text("New group"),
                  value: "New group",
                ),
                PopupMenuItem(
                  child: Text("New broadcast"),
                  value: "New broadcast",
                ),
                PopupMenuItem(
                  child: Text("Whatsapp Web"),
                  value: "Whatsapp Web",
                ),
                PopupMenuItem(
                  child: Text("Starred messages"),
                  value: "Starred messages",
                ),
                PopupMenuItem(
                  child: Text("Settings"),
                  value: "Settings",
                ),
              ];
            },
          )
        ],
        bottom: TabBar(
          controller: _controller,
          indicatorColor: Colors.white,
          labelColor: Theme.of(context).textSelectionColor,
          tabs: [
            Align(
              alignment: Alignment.topLeft,
              child: new Container(
                child: new Tab(
                  text: 'CHATS',
                ),
              ),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _controller,
        children: [
          ChatPage(
            chatmodels: widget.chatmodels,
            sourchat: widget.sourchat,
          )
        ],
      ),
    );
  }
}
