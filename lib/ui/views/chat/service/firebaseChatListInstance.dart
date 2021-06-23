// We do call the rest store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data
import 'dart:async';
import 'package:MobilityIntelMobileApp/models/chatListItem.dart';
import 'package:MobilityIntelMobileApp/ui/core/encryption/end2EndEncryption.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/chatService.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'localChatList.dart';

class FirebaseChatListInstance {
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>> _inst;
  FirebaseChatListInstance();

  Future<void> run() async {
    var userService = new UserService();
    var user = await userService.getUser(force: true);
    var localChatService = new LocalChatList();
    var chatService = new ChatService();
    End2EndEncryption decode = new End2EndEncryption();
    var conversationId = await chatService.getConversationId();
    _inst = FirebaseFirestore.instance
        .collection(conversationId)
        .orderBy('time', descending: true)
        .snapshots()
        .listen((QuerySnapshot querySnapshot) {
      querySnapshot.docs.forEach((document) async {
        localChatService.sendMessage(new ChatListItem(
            id: document.id,
            lastMessage: await decode.decrypt(document.get("lastMessage")),
            userId: document.id,
            userName: "test",
            timestamp:
                DateTime.parse(document.get("time").toDate().toString())));
      });
    });
  }

  void dispose() {
    _inst.cancel();
    _inst = null;
  }
}
