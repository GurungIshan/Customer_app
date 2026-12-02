import 'package:mero_din_app/features/customer/domain/repo/customer_dashboard_repository.dart';

import '../entities/customer_entity.dart';
import '../entities/company_entity.dart';
import '../entities/notice_entity.dart';
import '../entities/customer_feedback_entity.dart';
import '../entities/waste_request_entity.dart';

class CustomerDashboardData {
  final CustomerEntity customer;
  final CompanyEntity company;
  final List<NoticeEntity> notices;
  final List<CustomerFeedbackEntity> feedback;
  final List<WasteRequestEntity> wasteRequests;

  const CustomerDashboardData({
    required this.customer,
    required this.company,
    required this.notices,
    required this.feedback,
    required this.wasteRequests,
  });
}

class GetCustomerDashboardUseCase {
  final CustomerDashboardRepository repository;

  GetCustomerDashboardUseCase({required this.repository});

  Future<CustomerDashboardData> call() async {
    final results = await Future.wait([
      repository.getCustomerInfo(),
      repository.getCompanyInfo(),
      repository.getNotices(),
      repository.getCustomerFeedback(),
      repository.getWasteRequests(),
    ]);

    return CustomerDashboardData(
      customer: results[0] as CustomerEntity,
      company: results[1] as CompanyEntity,
      notices: results[2] as List<NoticeEntity>,
      feedback: results[3] as List<CustomerFeedbackEntity>,
      wasteRequests: results[4] as List<WasteRequestEntity>,
    );
  }
}