import 'dart:async';

import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'post_card_event.dart';
part 'post_card_state.dart';

class PostCardBloc extends Bloc<PostCardEvent, PostCardState> {
  PostCardBloc() : super(PostCardInitial());

  @override
  Stream<PostCardState> mapEventToState(
    PostCardEvent event,
  ) async* {
    try {
      if (event is LikePostCardEvent) {
        yield PostCardLoading(event.referenceId);
        RestApiService().likePost(event.referenceId);
        yield PostCardLiked(event.referenceId);
      } else if (event is UnlikePostCardEvent) {
        yield PostCardLoading(event.referenceId);
        RestApiService().unlikePost(event.referenceId);
        yield PostCardUnliked(event.referenceId);
      } else if (event is DeletePostCardEvent) {
        yield PostCardDeleting(event.referenceId);
        await RestApiService().deletePost(event.referenceId);
        yield PostCardDeleted(event.referenceId);
      }
    } catch (e) {
      yield PostCardError();
    }
  }
}
