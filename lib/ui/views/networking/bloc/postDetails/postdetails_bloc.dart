import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'postdetails_event.dart';
part 'postdetails_state.dart';

class PostDetailsBloc extends Bloc<PostdetailsEvent, PostDetailsState> {
  PostDetailsBloc() : super(PostdetailsInitial());

  @override
  Stream<PostDetailsState> mapEventToState(
    PostdetailsEvent event,
  ) async* {
    // TODO: implement mapEventToState
  }
}
