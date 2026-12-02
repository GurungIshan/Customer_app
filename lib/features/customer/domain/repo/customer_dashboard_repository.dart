import '../entities/customer_entity.dart';
import '../entities/company_entity.dart';
import '../entities/notice_entity.dart';
import '../entities/customer_feedback_entity.dart';
import '../entities/waste_request_entity.dart';

abstract class CustomerDashboardRepository {
  Future<CustomerEntity> getCustomerInfo();

  Future<CompanyEntity> getCompanyInfo();

  Future<List<NoticeEntity>> getNotices();

  Future<List<CustomerFeedbackEntity>> getCustomerFeedback();

  Future<List<WasteRequestEntity>> getWasteRequests();
}