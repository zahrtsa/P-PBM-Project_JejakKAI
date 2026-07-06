part of 'dashboard_bloc.dart';

abstract class DashboardEvent {
  const DashboardEvent();
}

class LoadDashboardDataEvent extends DashboardEvent {}

class ChangeTabEvent extends DashboardEvent {
  final int index;
  const ChangeTabEvent(this.index);
}
