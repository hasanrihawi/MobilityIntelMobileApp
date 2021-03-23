part of 'post_bloc.dart';

abstract class PostBlocState extends Equatable {
  const PostBlocState();

  @override
  List<Object> get props => [];
}

class PostInitial extends PostBlocState {}

class AttachmentLoading extends PostBlocState {}

class AttachmentLoaded extends PostBlocState {
  final Attachment attachment;

  AttachmentLoaded(this.attachment);
}
