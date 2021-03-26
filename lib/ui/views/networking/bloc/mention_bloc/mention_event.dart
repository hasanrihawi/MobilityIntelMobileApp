part of 'mention_bloc.dart';

abstract class MentionEvent extends Equatable {
  const MentionEvent();

  @override
  List<Object> get props => [];
}

class StartMention extends MentionEvent {
  final String name;

  StartMention(this.name) : super();
}

class StartHashtag extends MentionEvent {
  final String name;

  StartHashtag(this.name) : super();
}
