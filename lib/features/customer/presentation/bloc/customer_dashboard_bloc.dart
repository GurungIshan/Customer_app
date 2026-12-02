import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/customer/domain/usecases/get_customer_usecase.dart';
import 'customer_dashboard_event.dart';
import 'customer_dashboard_state.dart';

class CustomerDashboardBloc
    extends Bloc<CustomerDashboardEvent, CustomerDashboardState> {
  final GetCustomerDashboardUseCase getDashboardUseCase;

  CustomerDashboardBloc({
    required this.getDashboardUseCase,
  }) : super(CustomerDashboardInitial()) {
    on<LoadCustomerDashboardEvent>(_loadDashboard);
    on<RefreshCustomerDashboardEvent>(_refreshDashboard);
  }

  Future<void> _loadDashboard(
    LoadCustomerDashboardEvent event,
    Emitter<CustomerDashboardState> emit,
  ) async {
    emit(CustomerDashboardLoading());

    try {
      final data = await getDashboardUseCase();
      emit(CustomerDashboardLoaded(data));
    } catch (e) {
      emit(CustomerDashboardFailure(e.toString()));
    }
  }

  Future<void> _refreshDashboard(
    RefreshCustomerDashboardEvent event,
    Emitter<CustomerDashboardState> emit,
  ) async {
    try {
      final data = await getDashboardUseCase();
      emit(CustomerDashboardLoaded(data));
    } catch (e) {
      emit(CustomerDashboardFailure(e.toString()));
    }
  }
}