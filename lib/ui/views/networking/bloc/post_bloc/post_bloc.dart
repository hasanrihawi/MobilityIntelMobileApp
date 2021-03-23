import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'post_event.dart';
part 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostBlocState> {
  PostBloc() : super(PostInitial());

  @override
  Stream<PostBlocState> mapEventToState(
    PostEvent event,
  ) async* {}
}
