import 'dart:async';

import 'package:MobilityIntelMobileApp/ui/views/networking/service/networking_service.dart';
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
      var res = await new NetworkingService()
          .getMentionNames(event.name.replaceAll("_", " "));
      var s = res
          .map((e) => {
                'id': e.referenceId,
                'display': e.fullName.replaceAll(' ', '_'),
                'full_name': e.fullName.replaceAll(' ', '_'),
                'photo': e.imageUrl ?? "",
                'type': 'mention'
              })
          .toList();
      yield MentionListLoading();
      yield UpdatedMentionList(s);
      print("here's the data : ${event.name}");
    }

    if (event is StartHashtag) {
      var res = await new NetworkingService()
          .getHashtagNames(event.name.replaceAll("_", " "));
      var s = res
          .map((e) => {
                'id': e.replaceAll(' ', '_'),
                'display': e.replaceAll(' ', '_'),
                'full_name': e,
                'type': 'hashtag'
              })
          .toList();
      yield MentionListLoading();
      yield UpdatedHashtagList(s);
    }
  }
}
