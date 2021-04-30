part of 'networking_bloc.dart';

abstract class NetworkingEvent extends Equatable {
  const NetworkingEvent();

  @override
  List<Object> get props => [];
}

class LoadScreenDataEvent extends NetworkingEvent {
  final int skip;
  final int take;
  LoadScreenDataEvent(this.skip, this.take);
}

class LoadMoreDataEvent extends NetworkingEvent {
  final int skip;
  final int take;
  LoadMoreDataEvent(this.skip, this.take);
}
