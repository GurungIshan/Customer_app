import 'package:mero_din_app/features/taskmanager/domain/entities/employee_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/repositories/employee_repository.dart';

/// UseCase: Fetch list of employees
class GetEmployeesUseCase {
  final EmployeeRepository repository;

  GetEmployeesUseCase(this.repository);

  /// Execute the use case
  Future<List<Employee>> execute() async {
  try {
    final employeeModels = await repository.getEmployees();

    final employees = employeeModels.map((e) {
      return Employee(
        employeeID: e.employeeID,
        empCode: e.empCode,
        fullName: e.fullName,
        phoneNo: e.phoneNo,
        mobileNo: e.mobileNo,
        email: e.email,
        dateOfJoin: e.dateOfJoin,
        photo: e.photo,
        createdBy: e.createdBy,
        createdDate: e.createdDate,
        modifiedBy: e.modifiedBy,
        modifiedDate: e.modifiedDate,
        basicSalary: e.basicSalary,
        isEnrolledInPF: e.isEnrolledInPF,
        taxType: e.taxType,
        gender: e.gender,
        citAmount: e.citAmount,
        gradeAmount: e.gradeAmount,
        designationID: e.designationID,
        joinDate: e.joinDate,
        resignDate: e.resignDate,
        ppan: e.ppan,
        citizenshipNo: e.citizenshipNo,
        bankAccNo: e.bankAccNo,
        fileUpload: e.fileUpload,
        ssfCodeNo: e.ssfCodeNo,
        ssfAmount: e.ssfAmount,
        clientCode: e.clientCode,
      );
    }).toList();

    return employees;
  } catch (e) {
    rethrow;
  }
}
}
