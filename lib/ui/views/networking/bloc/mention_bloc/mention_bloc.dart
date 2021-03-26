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
      var res = await new NetworkingService().getMentionNames(event.name);
      var s = res
          .map((e) => {
                'id': e.replaceAll(' ', '_'),
                'display': e.replaceAll(' ', '_'),
                'full_name': e,
                'photo':
                    'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=650&w=940'
              })
          .toList();
      yield MentionListLoading();
      yield UpdatedMentionList(s);
      print("here's the data : ${event.name}");
    }

    if (event is StartHashtag) {
      var res = await new NetworkingService().getMentionNames(event.name);
      var s = res
          .map((e) => {
                'id': e.replaceAll(' ', '_'),
                'display': e.replaceAll(' ', '_'),
                'full_name': e,
                'photo':
                    'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&dpr=2&h=650&w=940'
              })
          .toList();
      yield MentionListLoading();
      yield UpdatedHashtagList(s);
      print("here's the data : ${event.name}");
    }
  }
}
