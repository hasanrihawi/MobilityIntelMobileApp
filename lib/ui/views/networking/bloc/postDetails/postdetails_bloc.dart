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
    // if (event is ProfileLoadScreenDataEvent) {
    //   try {
    //     var myUserInfo = await UserService().getUser();
    //     bool isSelfProfile = true;
    //   } on Exception catch (ex) {
    //     yield Error(ErrorConstants.defaultError);
    //     return;
    //   }
    // }
  }
}
