part of 'watch_list_bloc.dart';

abstract class WatchListState extends Equatable {
  const WatchListState();

  @override
  List<Object> get props => [];
}

class WatchListInitial extends WatchListState {}

class WatchListLoading extends WatchListState {}

class LoadMoreDataLoading extends WatchListState {}

class WatchListLoadingFinished extends WatchListState {
  final List<EditionForReturn> editions;
  WatchListLoadingFinished(this.editions);
}

class LoadMoreDataFinished extends WatchListState {
  final List<EditionForReturn> editions;
  LoadMoreDataFinished(this.editions);
}

class FilterDataLoading extends WatchListState {}

class Error extends WatchListState {
  final String errorMessage;

  Error(this.errorMessage);
}
