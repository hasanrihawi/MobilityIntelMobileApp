import 'dart:async';

import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/comment.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'postdetails_event.dart';
part 'postdetails_state.dart';

class PostDetailsBloc extends Bloc<PostdetailsEvent, PostDetailsState> {
  PostDetailsBloc() : super(PostdetailsInitial()) {
    LoadPostdetailsEvent event = LoadPostdetailsEvent();
    this.add(event);
  }

  @override
  Stream<PostDetailsState> mapEventToState(
    PostdetailsEvent event,
  ) async* {
    if (event is LoadPostdetailsEvent) {
      var currentUser = await UserService().getUser();
      yield PostdetailsLoaded(currentUser.referenceId);
    } else if (event is SaveNewCommentEvent) {
      yield CommentAdding();

      try {
        var currentProfile = await UserService().getUser();
        var comment =
            await new RestApiService().addComment(event.commentForAdd);
        Comment commentForReturn = Comment(
            referenceId: comment.referenceId,
            createdDate: comment.createdDate,
            description: comment.description,
            user: User.fromProfile(currentProfile));
        yield CommentAdded(commentForReturn);
      } on Exception catch (ex) {
        yield Error("An error has been occurred, please try again later!");
      }
    }
  }
}
