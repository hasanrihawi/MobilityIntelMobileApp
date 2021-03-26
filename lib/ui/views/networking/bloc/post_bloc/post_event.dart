part of 'post_bloc.dart';

abstract class PostEvent extends Equatable {
  const PostEvent();

  @override
  List<Object> get props => [];
}

class AttachmentAddedEvent extends PostEvent {
  final AttachmentForAdd attachment;
  AttachmentAddedEvent(this.attachment);
}

class SaveNewPostEvent extends PostEvent {
  final PostForAdd postForAdd;
  SaveNewPostEvent(this.postForAdd);
}
