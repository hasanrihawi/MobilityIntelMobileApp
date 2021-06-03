import 'dart:developer';

import 'package:MobilityIntelMobileApp/ui/views/chat/CustomUI/CustomCard.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Model/ChatModel.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Screens/IndividualPage.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Screens/SelectContact.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/bloc/chat_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/bloc/firebase_bloc/firebase_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/chatService.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatPage extends StatefulWidget {
  ChatPage({Key key, this.chatmodels, this.sourchat}) : super(key: key);
  final List<ChatModel> chatmodels;
  final ChatModel sourchat;

  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  Stream stream;
  final ScrollController listScrollController = ScrollController();
  String conversationId = "test";
  bool loading = false;
  int _limit = 20;
  int _limitIncrement = 20;
  ChatBloc bloc;
  FirebaseBloc bloc2;
  @override
  void initState() {
    var event = GetConversationId();
    bloc = ChatBloc();
    bloc2 = new FirebaseBloc();
    var event2 = StartStreaming();
    bloc2.add(event2);
    bloc.add(event);
    super.initState();
    // listScrollController.addListener(scrollListener);
  }

  void scrollListener() {
    if (listScrollController.offset >=
            listScrollController.position.maxScrollExtent &&
        !listScrollController.position.outOfRange) {
      setState(() {
        _limit += _limitIncrement;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ChatBloc>(
        create: (context) => bloc,
        child: BlocConsumer<ChatBloc, ChatState>(
            listener: (context, state) {
              loading = true;
              if (state is StartConversation) {
                loading = false;
                conversationId = state.conversationId;
                stream = FirebaseFirestore.instance
                    .collection(conversationId)
                    .snapshots();
              }
            },
            builder: (context, state) => _buildPage(context, state)));

    //      return BlocProvider<ChatBloc>(
    // create: (context) => bloc,
    // child: BlocConsumer<ChatBloc, ChatState>(
    //     listener: (context, state) {
    //       loading = true;
    //       if (state is StartConversation) {
    //         loading = false;
    //         conversationId = state.conversationId;
    //         stream = FirebaseFirestore.instance
    //             .collection(conversationId)
    //             .snapshots();
    //       }
    //     },
    //     builder: (context, state) => _buildPage(context, state)));
  }

  _buildPage(BuildContext context, ChatState state) {
    if (state is StartConversation)
      return StreamBuilder(
          stream: stream,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(
                child: CircularProgressIndicator(),
              );
            } else {
              // var chatModels = <ChatModel>[];
              // for (var i = 0; i < snapshot.data.docs.length; i++) {
              //   var doc = snapshot.data.docs[i];
              //   var service = new RestApiService();
              //   service.getOtherUserSocialSummury(doc.id).then((value) {
              //     chatModels.add(new ChatModel(
              //         id: value.user.referenceId,
              //         name: value.user.fullName,
              //         icon: value.user.imageUrl,
              //         businessName: value.user.businessName));
              //   });
              // }
              return Scaffold(
                floatingActionButton: FloatingActionButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (builder) => SelectContact()));
                  },
                  child: Icon(
                    Icons.chat,
                    color: Colors.white,
                  ),
                ),
                body: ListView.builder(
                  itemCount: snapshot.data.docs.length,
                  controller: listScrollController,
                  itemBuilder: (contex, index) {
                    var doc = snapshot.data.docs[index];
                    print("user to show " + doc.id);
                    return GestureDetector(
                      onTap: () {
                        // setState(() {
                        //   stream = null;
                        // });
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (contex) => IndividualPage(
                                      sourchat: new ChatModel(
                                          id: doc.id, name: "gg", icon: ""),
                                    )));
                      },
                      child: CustomCard(
                        chatModel: doc,
                      ),
                    );
                  },
                ),
              );
            }
          });
    else
      return Center(
        child: CircularProgressIndicator(),
      );
  }
}
