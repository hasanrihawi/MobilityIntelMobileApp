import 'package:MobilityIntelMobileApp/models/chatListItem.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/CustomUI/CustomCard.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Model/ChatModel.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Screens/SelectContact.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/bloc/chat_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/firebaseChatListInstance.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/localChatList.dart';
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
  @override
  void initState() {
    var event = GetConversationId();
    bloc = ChatBloc();
    bloc.add(event);
    FirebaseChatListInstance chatListInstance = new FirebaseChatListInstance();
    chatListInstance.run();
    super.initState();
    // listScrollController.addListener(scrollListener);
  }

  void dispose() {
    stream = null;
    super.dispose();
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
    if (state is StartConversation) {
      return Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (builder) => SelectContact()));
            },
            child: Icon(
              Icons.chat,
              color: Colors.white,
            ),
          ),
          body: StreamBuilder(
              stream: LocalChatList.stream,
              initialData: LocalChatList.chatListItems[state.userId],
              builder: (context, snapshot) {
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
                if (LocalChatList.chatListItems[state.userId] != null)
                  return ListView.builder(
                    itemCount: LocalChatList.chatListItems[state.userId].length,
                    controller: listScrollController,
                    itemBuilder: (contex, index) {
                      var doc =
                          LocalChatList.chatListItems[state.userId][index];
                      return GestureDetector(
                        onTap: () {
                          // setState(() {
                          //   stream = null;
                          // });
                          // Navigator.push(
                          //     context,
                          //     MaterialPageRoute(
                          //         builder: (contex) => IndividualPage(
                          //               sourchat: new ChatModel(id: doc.id),
                          //             )));
                        },
                        child: CustomCard(
                          chatModel: doc,
                        ),
                      );
                    },
                  );
                else
                  return Center(
                    child: CircularProgressIndicator(),
                  );
              }));
    } else
      return Center(
        child: CircularProgressIndicator(),
      );
  }
}
