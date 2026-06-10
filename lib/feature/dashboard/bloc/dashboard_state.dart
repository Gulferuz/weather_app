part of 'dashboard_bloc.dart';

@immutable
sealed class DashboardState {}

final class DashboardInitial extends DashboardState {}
class DashboardLoading extends DashboardState{}
class DashboardError extends DashboardState{
  final String texterror;
  DashboardError(this.texterror);
}
class DashboardSuccess extends DashboardState{
  final double temp;
  final String city;
  final DateTime date;

  DashboardSuccess(this.temp,this.city,this.date);

}
