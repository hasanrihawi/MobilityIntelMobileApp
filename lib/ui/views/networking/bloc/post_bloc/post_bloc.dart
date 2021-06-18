import 'dart:async';

import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/utils/services/rest_api_service.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logging/logging.dart';

part 'post_event.dart';
part 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostBlocState> {
  PostBloc() : super(PostInitial());
  AttachmentForAdd attachment;
  final logger = Logger("PostBloc");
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
        AttachmentForAdd addedattachment;
        if (attachment != null) {
          addedattachment =
              await new RestApiService().addAttachment(attachment);
        }
        PostForAdd post;
        if (addedattachment != null)
          post = PostForAdd(
              description: event.postForAdd.description,
              topics: event.postForAdd.topics,
              mentions: event.postForAdd.mentions,
              attachments: [addedattachment]);
        else
          post = PostForAdd(
              description: event.postForAdd.description,
              mentions: event.postForAdd.mentions,
              topics: event.postForAdd.topics);
        await new RestApiService().addPost(post);
        yield PostAdded();
      } on Exception catch (ex) {
        yield PostAddingError(ErrorConstants.defaultError);
        logger.severe(ex);
      }
    }
  }
}
