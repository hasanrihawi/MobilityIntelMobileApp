part of 'watch_list_bloc.dart';

abstract class WatchListEvent extends Equatable {
  const WatchListEvent();

  @override
  List<Object> get props => [];
}

class LoadScreenDataEvent extends WatchListEvent {
  LoadScreenDataEvent();
}

class LoadMoreDataEvent extends WatchListEvent {
  final int skip;
  final int take;
  final List<String> selectedBrands;
  final List<String> selectedCategories;
  final String keyword;
  LoadMoreDataEvent(this.skip, this.take, this.selectedBrands,
      this.selectedCategories, this.keyword);
}
