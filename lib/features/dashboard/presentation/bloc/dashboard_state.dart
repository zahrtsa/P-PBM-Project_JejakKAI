part of 'dashboard_bloc.dart';

abstract class DashboardState {
  final int tabIndex;
  const DashboardState({this.tabIndex = 0});
}

class DashboardInitial extends DashboardState {
  const DashboardInitial({int tabIndex = 0}) : super(tabIndex: tabIndex);
}

class DashboardLoading extends DashboardState {
  const DashboardLoading({required super.tabIndex});
}

class DashboardLoaded extends DashboardState {
  final List<BarangEntity> barangTerbaru;

  const DashboardLoaded({required super.tabIndex, required this.barangTerbaru});
}

class DashboardError extends DashboardState {
  final String message;
  const DashboardError({required super.tabIndex, required this.message});
}
