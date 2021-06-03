import 'dart:async';
import 'dart:developer';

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
      FirebaseFirestore.instance
          .collection("691427f7-8f88-46e6-8000-1bcc47c0207e")
          .doc("47b4c9ac-13ff-423d-8442-75ccaba0ee81")
          .collection("Messages")
          // .orderBy('SenderDate', descending: true)
          .snapshots()
          .listen((QuerySnapshot querySnapshot) {
        log("Value from controller: ---------------------");
        querySnapshot.docChanges.forEach((document) =>
            print("Value from controller: " + document.doc.get("Message")));
      });
    }
  }
}
