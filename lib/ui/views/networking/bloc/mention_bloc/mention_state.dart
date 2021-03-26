part of 'mention_bloc.dart';

abstract class MentionState extends Equatable {
  const MentionState();

  @override
  List<Object> get props => [];
}

class MentionInitial extends MentionState {}

class MentionListLoading extends MentionState {}

class UpdatedMentionList extends MentionState {
  final List<Map<String, String>> data;
  UpdatedMentionList(this.data);
}

class UpdatedHashtagList extends MentionState {
  final List<Map<String, String>> data;
  UpdatedHashtagList(this.data);
}
