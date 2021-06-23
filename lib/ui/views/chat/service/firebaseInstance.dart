// We do call the rest store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data
import 'dart:async';
import 'dart:developer';
import 'package:MobilityIntelMobileApp/models/chatMessage.dart';
import 'package:MobilityIntelMobileApp/ui/core/encryption/end2EndEncryption.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/chatService.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'localChatService.dart';

class FirebaseInstance {
  final String _documentId;
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>> _inst;
  FirebaseInstance(this._documentId);

  Future<void> run() async {
    var userService = new UserService();
    var user = await userService.getUser(force: true);
    var localChatService = new LocalChatService();
    var chatService = new ChatService();
    End2EndEncryption decode = new End2EndEncryption();
    var conversationId = await chatService.getConversationId();
    _inst = FirebaseFirestore.instance
        .collection(conversationId)
        .doc(_documentId)
        .collection("Messages")
        .orderBy('SenderDate', descending: true)
        .snapshots()
        .listen((QuerySnapshot querySnapshot) {
      querySnapshot.docChanges.forEach((document) async {
        log("i got a new message from" + _documentId);
        localChatService.addMessage(new ChatMessage(
            id: document.doc.id,
            message: await decode.decrypt(document.doc.get("Message")),
            fromId: _documentId,
            selfMessage: document.doc.get("Source") == "Self" ? true : false,
            timestamp: DateTime.parse(
                document.doc.get("SenderDate").toDate().toString())));
      });
    });
  }

  void dispose() {
    if (_inst != null) _inst.cancel();
    _inst = null;
  }
}
