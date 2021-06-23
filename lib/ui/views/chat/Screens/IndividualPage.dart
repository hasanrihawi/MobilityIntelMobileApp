// import 'package:camera/camera.dart';
// import 'package:chatapp/CustomUI/CameraUI.dart';
import 'dart:developer';
import 'dart:ffi';

import 'package:MobilityIntelMobileApp/models/chatMessage.dart';
import 'package:MobilityIntelMobileApp/models/chatMessageRequest.dart';
import 'package:MobilityIntelMobileApp/models/chatMessageToSend.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/CustomUI/OwnMessgaeCrad.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/CustomUI/ReplyCard.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Model/ChatModel.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Model/MessageModel.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/bloc/chat_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/chatService.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/firebaseInstance.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/localChatService.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/sendMessageHandler.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class IndividualPage extends StatefulWidget {
  IndividualPage({Key key, this.sourchat}) : super(key: key);
  final ChatModel sourchat;
  @override
  _IndividualPageState createState() => _IndividualPageState();
}

class _IndividualPageState extends State<IndividualPage> {
  bool show = false;
  FocusNode focusNode = FocusNode();
  // IO.Socket socket;
  bool sendButton = false;
  List<MessageModel> messages = [];
  TextEditingController _controller = TextEditingController();
  FirebaseInstance fb;
  List<ChatMessage> messagesToShow = [];
  @override
  void dispose() {
    _controller.dispose();

    _scrollController.dispose();
    fb.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController()
      ..addListener(() {
        setState(() {
          if (_scrollController.offset >= 400) {
            _showBackToTopButton = true; // show the back-to-top button
          } else {
            _showBackToTopButton = false; // hide the back-to-top button
          }
        });
      });
    var event = GetConversationId();
    bloc = ChatBloc();
    bloc.add(event);
    fb = new FirebaseInstance(widget.sourchat.id);
    fb.run();

    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        setState(() {
          show = false;
        });
      }
    });
  }

  void _scrollToTop() {
    _scrollController.animateTo(0,
        duration: Duration(seconds: 1), curve: Curves.linear);
  }

  Future<void> sendMessage(String message) async {
    if (message == null || message.trim() == "" || message == "") return;

    // var messageModel =
    // MessageModel(type: "Self", message: message, time: DateTime.now());
    // messages.add(messageModel);
    var service = new ChatService();
    var messageToSend = new ChatMessageRequest(
        receiverid: widget.sourchat.id,
        receiverMessage: message,
        senderMessage: message);
    service.sendMessage(messageToSend);
    // setMessage("source", message);
    // socket.emit("message",
    //     {"message": message, "sourceId": sourceId, "targetId": targetId});
  }

  bool _showBackToTopButton = false;
  ScrollController _scrollController;
  String conversationId = "init";
  ChatBloc bloc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ChatBloc>(
        create: (context) => bloc,
        child: BlocConsumer<ChatBloc, ChatState>(
            listener: (context, state) {
              if (state is StartConversation) {
                conversationId = state.conversationId;
              }
            },
            builder: (context, state) => _buildPage(context, state)));
  }

  String messageDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    final aDate = DateTime(date.year, date.month, date.day);
    if (aDate == today) {
      return DateFormat.Hm().format(date);
    } else if (aDate == yesterday) {
      return "yesterday";
    } else {
      return DateFormat.MMMd().format(aDate) +
          " " +
          DateFormat.Hm().format(date);
    }
  }

  _buildPage(BuildContext context, ChatState state) {
    if (state is StartConversation) {
      var localChatService = new LocalChatService();
      localChatService.run(state.userId);
      var sendMessageHandler = new SendMessageHandler();
      sendMessageHandler.run(state.userId);
      localChatService.run(state.userId);
      return Stack(
        children: [
          Image.asset(
            "assets/whatsapp_Back.png",
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            fit: BoxFit.cover,
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(60),
              child: AppBar(
                leadingWidth: 70,
                titleSpacing: 0,
                leading: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.arrow_back,
                        size: 24,
                        color: Theme.of(context).textSelectionColor,
                      ),
                      Container(
                          width: 40,
                          height: 40,
                          child: GestureDetector(
                              child: CachedNetworkImage(
                            imageUrl: widget.sourchat.icon ?? "",
                            imageBuilder: (context, imageProvider) => Container(
                                decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.fill,
                              ),
                            )),
                            placeholder: (context, url) =>
                                CircularProgressIndicator(),
                            errorWidget: (context, url, error) => CircleAvatar(
                              foregroundColor:
                                  Theme.of(context).textSelectionColor,
                              backgroundColor: Theme.of(context)
                                  .accentColor
                                  .withOpacity(0.4),
                              child: Text(
                                widget.sourchat.name[0],
                                style: TextStyle(fontSize: 25),
                              ),
                            ),
                          )))
                    ],
                  ),
                ),
                title: InkWell(
                  onTap: () {},
                  child: Container(
                    margin: EdgeInsets.all(6),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.sourchat.name,
                          style: TextStyle(
                              fontSize: 18.5,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).textSelectionColor),
                        ),
                        // Text(
                        //   "last seen today at 12:05",
                        //   style: TextStyle(
                        //     fontSize: 13,
                        //   ),
                        // )
                      ],
                    ),
                  ),
                ),
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              ),
            ),
            body: StreamBuilder(
                stream: LocalChatService.stream,
                //  FirebaseFirestore.instance
                //     .collection(conversationId)
                //     .doc(widget.sourchat.id)
                //     .collection("Messages")
                //     .orderBy('SenderDate', descending: true)
                //     .snapshots(),
                builder: (context, snapshot) {
                  // if (!snapshot.hasData) {
                  //   return Center(
                  //     child: CircularProgressIndicator(
                  //       valueColor: AlwaysStoppedAnimation<Color>(Color(0xfff5a623)),
                  //     ),
                  //   );
                  // } else
                  {
                    messages = [];
                    if (LocalChatService.messageList[state.userId] != null) {
                      messagesToShow = LocalChatService
                          .messageList[state.userId]
                          .where(
                              (element) => element.fromId == widget.sourchat.id)
                          .toList();
                    }
                    // for (var i = 0; i < snapshot.data.docs.length; i++) {
                    //   var item = snapshot.data.docs[i] as DocumentSnapshot;

                    //   MessageModel messageModel = MessageModel(
                    //       type: item.get("Source"),
                    //       message: item.get("Message"),
                    //       time: DateTime.parse(
                    //           item.get("SenderDate").toDate().toString()));
                    //   messages.add(messageModel);
                    // }

                    for (var i = 0; i < messagesToShow.length; i++) {
                      var item = messagesToShow[i];

                      MessageModel messageModel = MessageModel(
                          type: item.fromId,
                          message: item.message,
                          selfMessage: item.selfMessage,
                          time: DateTime.parse(item.timestamp.toString()));

                      messages.add(messageModel);
                    }
                    return Container(
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 70),
                            child: Container(
                              height: MediaQuery.of(context).size.height - 150,
                              child: ListView.builder(
                                controller: _scrollController,
                                reverse: true,
                                shrinkWrap: true,
                                itemCount: messages.length,
                                itemBuilder: (context, index) {
                                  if (messages[index].selfMessage) {
                                    return OwnMessageCard(
                                      message: messages[index].message,
                                      time: messageDate(messages[index].time),
                                    );
                                  } else {
                                    return ReplyCard(
                                        message: messages[index].message,
                                        time:
                                            messageDate(messages[index].time));
                                  }
                                },
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: MediaQuery.of(context).size.width -
                                          60,
                                      child: Card(
                                        margin: EdgeInsets.only(
                                            left: 2, right: 2, bottom: 8),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(25),
                                        ),
                                        child: TextFormField(
                                          controller: _controller,
                                          enableInteractiveSelection: true,
                                          focusNode: focusNode,
                                          textAlignVertical:
                                              TextAlignVertical.center,
                                          keyboardType: TextInputType.multiline,
                                          maxLines: 5,
                                          minLines: 1,
                                          decoration: InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Type a message",
                                            hintStyle:
                                                TextStyle(color: Colors.grey),
                                            contentPadding: EdgeInsets.all(5),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 8,
                                        right: 2,
                                        left: 2,
                                      ),
                                      child: CircleAvatar(
                                        radius: 25,
                                        backgroundColor: Color(0xFF128C7E),
                                        child: IconButton(
                                            icon: Icon(
                                              Icons.send,
                                              color: Colors.white,
                                            ),
                                            onPressed: () async {
                                              sendMessageHandler.sendMessage(
                                                  new ChatMessageToSend(
                                                      id: _controller.text,
                                                      message: _controller.text,
                                                      selfMessage: true,
                                                      showTemporary: true,
                                                      addedDate: DateTime.now(),
                                                      fromId:
                                                          widget.sourchat.id));
                                              // await sendMessage(
                                              //     _controller.text);
                                              _controller.clear();
                                            }),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                }),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.startDocked,
            floatingActionButton: _showBackToTopButton == false
                ? null
                : Container(
                    margin: const EdgeInsets.only(bottom: 50.0),
                    child: SizedBox(
                        height: 40.0,
                        width: 40.0,
                        child: FittedBox(
                          child: FloatingActionButton(
                            child: Icon(Icons.arrow_downward),
                            onPressed: _scrollToTop,
                          ),
                        )),
                  ),
          ),
        ],
      );
    }
  }
}
