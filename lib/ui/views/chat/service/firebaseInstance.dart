// We do call the rest store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data
import 'dart:async';
import 'package:MobilityIntelMobileApp/models/chatMessage.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/chatService.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'localChatService.dart';

class FirebaseInstance {
  final String _documentId;
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>> _inst;
  FirebaseInstance(this._documentId);

  Future<void> run() async {
    var localChatService = new LocalChatService();
    var chatService = new ChatService();
    var conversationId = await chatService.getConversationId();
    _inst = FirebaseFirestore.instance
        .collection(conversationId)
        .doc(_documentId)
        .collection("Messages")
        .orderBy('SenderDate', descending: true)
        .snapshots()
        .listen((QuerySnapshot querySnapshot) {
      querySnapshot.docChanges.forEach((document) {
        localChatService.sendMessage(new ChatMessage(
            id: document.doc.id,
            message: document.doc.get("Message"),
            fromId: _documentId,
            selfMessage: document.doc.get("Source") == "Self" ? true : false,
            timestamp: DateTime.parse(
                document.doc.get("SenderDate").toDate().toString())));
      });
    });
  }

  void dispose() {
    _inst.cancel();
    _inst = null;
  }
}
