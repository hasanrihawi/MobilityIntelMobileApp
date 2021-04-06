import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'post_card_event.dart';
part 'post_card_state.dart';

class PostCardBloc extends Bloc<PostCardEvent, PostCardState> {
  PostCardBloc() : super(PostCardInitial());

  @override
  Stream<PostCardState> mapEventToState(
    PostCardEvent event,
  ) async* {
    // TODO: implement mapEventToState
  }
}
