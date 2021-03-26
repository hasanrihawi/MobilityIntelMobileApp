import 'dart:async';

import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'post_event.dart';
part 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostBlocState> {
  PostBloc() : super(PostInitial());
  AttachmentForAdd attachment;

  @override
  Stream<PostBlocState> mapEventToState(
    PostEvent event,
  ) async* {
    if (event is AttachmentAddedEvent) {
      yield AttachmentLoading();
      attachment = event.attachment;
      yield AttachmentLoaded(event.attachment);
    } else if (event is SaveNewPostEvent) {
      yield PostAdding();

      try {
        await new RestApiService()
            .addAttachment(event.postForAdd.attachments[0]);
        await new RestApiService().addPost(event.postForAdd);
        yield PostAdded();
      } on Exception catch (ex) {
        var x = 1;
        // yield AccountInfoError(
        //     "An error has been occurred, please try again", model);
      }
    }
  }
}
