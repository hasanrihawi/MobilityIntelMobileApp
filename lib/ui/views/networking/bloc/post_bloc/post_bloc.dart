import 'dart:async';

import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'post_event.dart';
part 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostBlocState> {
  PostBloc() : super(PostInitial());
  Attachment attachment;

  @override
  Stream<PostBlocState> mapEventToState(
    PostEvent event,
  ) async* {
    if (event is AttachmentAddedEvent) {
      yield AttachmentLoading();
      attachment = event.attachment;
      yield AttachmentLoaded(event.attachment);
    }
  }
}
