import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'mention_event.dart';
part 'mention_state.dart';

class MentionBloc extends Bloc<MentionEvent, MentionState> {
  MentionBloc() : super(MentionInitial());

  @override
  Stream<MentionState> mapEventToState(
    MentionEvent event,
  ) async* {
    if (event is StartMention) {
      print("here's the data : ${event.name}");
    }
  }
}
