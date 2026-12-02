import 'package:mero_din_app/features/customer/domain/usecases/get_customer_usecase.dart';

abstract class CustomerDashboardState {}

class CustomerDashboardInitial extends CustomerDashboardState {}

class CustomerDashboardLoading extends CustomerDashboardState {}

class CustomerDashboardLoaded extends CustomerDashboardState {
  final CustomerDashboardData dashboardData;

  CustomerDashboardLoaded(this.dashboardData);
}

class CustomerDashboardFailure extends CustomerDashboardState {
  final String message;

  CustomerDashboardFailure(this.message);
}
