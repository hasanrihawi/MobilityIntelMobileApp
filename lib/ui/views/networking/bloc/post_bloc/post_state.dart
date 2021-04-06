part of 'post_bloc.dart';

abstract class PostBlocState extends Equatable {
  const PostBlocState();

  @override
  List<Object> get props => [];
}

class PostInitial extends PostBlocState {}

class AttachmentLoading extends PostBlocState {}

class AttachmentLoaded extends PostBlocState {
  final AttachmentForAdd attachment;

  AttachmentLoaded(this.attachment);
}

class PostAdding extends PostBlocState {}

class PostAdded extends PostBlocState {}

class PostAddingError extends PostBlocState {
  final String errorMessage;

  PostAddingError(this.errorMessage) : super();
}
