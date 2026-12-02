import 'package:mero_din_app/features/customer/data/datasource/customer_dashboard_remote_datasource.dart';
import 'package:mero_din_app/features/customer/domain/repo/customer_dashboard_repository.dart';

import '../../domain/entities/customer_entity.dart';
import '../../domain/entities/company_entity.dart';
import '../../domain/entities/notice_entity.dart';
import '../../domain/entities/customer_feedback_entity.dart';
import '../../domain/entities/waste_request_entity.dart';

class CustomerDashboardRepositoryImpl implements CustomerDashboardRepository {
  final CustomerDashboardRemoteDataSource remoteDataSource;

  CustomerDashboardRepositoryImpl({required this.remoteDataSource});

  @override
  Future<CustomerEntity> getCustomerInfo() {
    return remoteDataSource.getCustomerInfo();
  }

  @override
  Future<CompanyEntity> getCompanyInfo() {
    return remoteDataSource.getCompanyInfo();
  }

  @override
  Future<List<NoticeEntity>> getNotices() {
    return remoteDataSource.getNotices();
  }

  @override
  Future<List<CustomerFeedbackEntity>> getCustomerFeedback() {
    return remoteDataSource.getCustomerFeedback();
  }

  @override
  Future<List<WasteRequestEntity>> getWasteRequests() {
    return remoteDataSource.getWasteRequests();
  }
}
