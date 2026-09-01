import 'package:mero_din_app/features/taskmanager/data/models/employee_model.dart';

abstract class EmployeeRepository {
  Future<List<EmployeeModel>> getEmployees();
}
