part of 'networking_bloc.dart';

abstract class NetworkingEvent extends Equatable {
  const NetworkingEvent();

  @override
  List<Object> get props => [];
}

class LoadScreenDataEvent extends NetworkingEvent {
  final int skip;
  final int take;
  final String keyword;
  LoadScreenDataEvent(this.skip, this.take, this.keyword);
}

class LoadMoreDataEvent extends NetworkingEvent {
  final int skip;
  final int take;
  final String keyword;
  LoadMoreDataEvent(this.skip, this.take, this.keyword);
}
