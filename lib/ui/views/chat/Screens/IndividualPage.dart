// import 'package:camera/camera.dart';
// import 'package:chatapp/CustomUI/CameraUI.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/CustomUI/OwnMessgaeCrad.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/CustomUI/ReplyCard.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Model/ChatModel.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/Model/MessageModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class IndividualPage extends StatefulWidget {
  IndividualPage({Key key, this.chatModel, this.sourchat}) : super(key: key);
  final DocumentSnapshot chatModel;
  final DocumentSnapshot sourchat;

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
  @override
  void initState() {
    super.initState();
    connect();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        setState(() {
          show = false;
        });
      }
    });
  }

  void connect() {
    // socket = IO.io("http://192.168.43.92:5000", <String, dynamic>{
    //   "transports": ["websocket"],
    //   "autoConnect": false,
    // });
    // socket.connect();
    // socket.emit("signin", widget.sourchat.id);
    // socket.onConnect((data) {
    //   print("Connected");
    //   socket.on("message", (msg) {
    //     print(msg);
    //     setMessage("destination", msg["message"]);
    //   });
    // });
    // print(socket.connected);
  }

  void sendMessage(String message, int sourceId, int targetId) {
    setMessage("source", message);
    // socket.emit("message",
    //     {"message": message, "sourceId": sourceId, "targetId": targetId});
  }

  void setMessage(String type, String message) {
    MessageModel messageModel = MessageModel(type: type, message: message);
    print(messages);

    // setState(() {
    //   messages.add(messageModel);
    // });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('channelId')
            .doc(widget.chatModel.id)
            .collection("Messages")
            .orderBy('Time', descending: false)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xfff5a623)),
              ),
            );
          } else {
            messages = [];
            for (var i = 0; i < snapshot.data.docs.length; i++) {
              var item = snapshot.data.docs[i] as DocumentSnapshot;

              MessageModel messageModel = MessageModel(
                  type: item.get("Source"),
                  message: item.get("Message"),
                  time: DateTime.parse(item.get("Time").toDate().toString()));
              messages.add(messageModel);
            }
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
                            CircleAvatar(
                              child: SvgPicture.asset(
                                "assets/images/person.svg",
                                color: Colors.white,
                                height: 36,
                                width: 36,
                              ),
                              radius: 20,
                              backgroundColor: Colors.blueGrey,
                            ),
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
                                widget.chatModel.get("nickname"),
                                style: TextStyle(
                                    fontSize: 18.5,
                                    fontWeight: FontWeight.bold,
                                    color:
                                        Theme.of(context).textSelectionColor),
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
                      backgroundColor:
                          Theme.of(context).scaffoldBackgroundColor,
                    ),
                  ),
                  body: Container(
                    height: MediaQuery.of(context).size.height,
                    width: MediaQuery.of(context).size.width,
                    child: WillPopScope(
                      child: Stack(
                        children: [
                          Container(
                            height: MediaQuery.of(context).size.height - 150,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: messages.length,
                              itemBuilder: (context, index) {
                                if (messages[index].type == "Self") {
                                  return OwnMessageCard(
                                    message: messages[index].message,
                                    time: DateFormat.Hm()
                                        .format(messages[index].time),
                                  );
                                } else {
                                  return ReplyCard(
                                    message: messages[index].message,
                                  );
                                }
                              },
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
                                          focusNode: focusNode,
                                          textAlignVertical:
                                              TextAlignVertical.center,
                                          keyboardType: TextInputType.multiline,
                                          maxLines: 5,
                                          minLines: 1,
                                          onChanged: (value) {
                                            if (value.length > 0) {
                                              setState(() {
                                                sendButton = true;
                                              });
                                            } else {
                                              setState(() {
                                                sendButton = false;
                                              });
                                            }
                                          },
                                          decoration: InputDecoration(
                                            border: InputBorder.none,
                                            hintText: "Type a message",
                                            hintStyle:
                                                TextStyle(color: Colors.grey),
                                            prefixIcon: IconButton(
                                              icon: Icon(
                                                show
                                                    ? Icons.keyboard
                                                    : Icons
                                                        .emoji_emotions_outlined,
                                              ),
                                              onPressed: () {
                                                if (!show) {
                                                  focusNode.unfocus();
                                                  focusNode.canRequestFocus =
                                                      false;
                                                }
                                                setState(() {
                                                  show = !show;
                                                });
                                              },
                                            ),
                                            suffixIcon: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                IconButton(
                                                  icon: Icon(Icons.attach_file),
                                                  onPressed: () {
                                                    showModalBottomSheet(
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        context: context,
                                                        builder: (builder) =>
                                                            bottomSheet());
                                                  },
                                                ),
                                                IconButton(
                                                  icon: Icon(Icons.camera_alt),
                                                  onPressed: () {
                                                    // Navigator.push(
                                                    //     context,
                                                    //     MaterialPageRoute(
                                                    //         builder: (builder) =>
                                                    //             CameraApp()));
                                                  },
                                                ),
                                              ],
                                            ),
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
                                            sendButton ? Icons.send : Icons.mic,
                                            color: Colors.white,
                                          ),
                                          onPressed: () {
                                            if (sendButton) {
                                              // sendMessage(
                                              //     _controller.text,
                                              //     widget.sourchat.id,
                                              //     widget.chatModel.id);
                                              _controller.clear();
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                show ? emojiSelect() : Container(),
                              ],
                            ),
                          ),
                        ],
                      ),
                      onWillPop: () {
                        if (show) {
                          setState(() {
                            show = false;
                          });
                        } else {
                          Navigator.pop(context);
                        }
                        return Future.value(false);
                      },
                    ),
                  ),
                ),
              ],
            );
          }
        });
  } /////////////////////////

  Widget bottomSheet() {
    return Container(
      height: 278,
      width: MediaQuery.of(context).size.width,
      child: Card(
        margin: const EdgeInsets.all(18.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  iconCreation(
                      Icons.insert_drive_file, Colors.indigo, "Document"),
                  SizedBox(
                    width: 40,
                  ),
                  iconCreation(Icons.camera_alt, Colors.pink, "Camera"),
                  SizedBox(
                    width: 40,
                  ),
                  iconCreation(Icons.insert_photo, Colors.purple, "Gallery"),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  iconCreation(Icons.headset, Colors.orange, "Audio"),
                  SizedBox(
                    width: 40,
                  ),
                  iconCreation(Icons.location_pin, Colors.teal, "Location"),
                  SizedBox(
                    width: 40,
                  ),
                  iconCreation(Icons.person, Colors.blue, "Contact"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget iconCreation(IconData icons, Color color, String text) {
    return InkWell(
      onTap: () {},
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: color,
            child: Icon(
              icons,
              // semanticLabel: "Help",
              size: 29,
              color: Colors.white,
            ),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              // fontWeight: FontWeight.w100,
            ),
          )
        ],
      ),
    );
  }

  Widget emojiSelect() {
    return Text("data");
  }
}
