part of 'networking_bloc.dart';

abstract class NetworkingEvent extends Equatable {
  const NetworkingEvent();

  @override
  List<Object> get props => [];
}

class LoadScreenDataEvent extends NetworkingEvent {
  LoadScreenDataEvent();
}
