import 'dart:async';
import 'dart:developer';

import 'package:MobilityIntelMobileApp/models/chatMessage.dart';
import 'package:MobilityIntelMobileApp/ui/views/chat/service/localChatService.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

part 'firebase_event.dart';
part 'firebase_state.dart';

class FirebaseBloc extends Bloc<FirebaseEvent, FirebaseState> {
  FirebaseBloc() : super(FirebaseInitial());

  @override
  Stream<FirebaseState> mapEventToState(
    FirebaseEvent event,
  ) async* {
    if (event is StartStreaming) {
      // var localChatService = new LocalChatService();
      // FirebaseFirestore.instance
      //     .collection("691427f7-8f88-46e6-8000-1bcc47c0207e")
      //     // .doc("21be2158-cec8-4c1f-8393-4aafed9567c4")
      //     // .collection("Messages")
      //     // .orderBy('SenderDate', descending: true)
      //     .snapshots()
      //     .listen((QuerySnapshot querySnapshot) {
      //   log("Value from controller: ---------------------");
      //   querySnapshot.docs.forEach((document) {
      //     document.id;
      //   });
      //   log("element data: " + querySnapshot.metadata.toString());
      //   querySnapshot.docChanges.forEach((document) {
      //     localChatService.sendMessage(new ChatMessage(
      //         id: document.doc.id,
      //         message: document.doc.get("Message"),
      //         fromId: "21be2158-cec8-4c1f-8393-4aafed9567c4",
      //         timestamp: DateTime.parse(
      //             document.doc.get("SenderDate").toDate().toString())));
      //   });
      // });
    }
  }
}
