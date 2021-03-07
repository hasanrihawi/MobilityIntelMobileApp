part of 'dashboard_bloc.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoadingFinished extends DashboardState {
  final List<BrandsDaily> brandsDailyList;
  DashboardLoadingFinished(this.brandsDailyList);
}

class Error extends DashboardState {
  final String errorMessage;

  Error(this.errorMessage);
}
