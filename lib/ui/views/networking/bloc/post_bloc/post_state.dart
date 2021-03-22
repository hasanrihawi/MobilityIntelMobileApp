part of 'post_bloc.dart';

abstract class PostBlocState extends Equatable {
  const PostBlocState();

  @override
  List<Object> get props => [];
}

class PostInitial extends PostBlocState {}

class MentionListLoading extends PostBlocState {}

class UpdatedMentionList extends PostBlocState {
  final List<Map<String, String>> data;
  UpdatedMentionList(this.data);
}
