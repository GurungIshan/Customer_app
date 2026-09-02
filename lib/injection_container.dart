import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:mero_din_app/core/network/dio_provider.dart';
import 'package:mero_din_app/core/services/signalr_service.dart';
import 'package:mero_din_app/features/auth/domain/usecases/forget_password_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/signup_usecase.dart';
import 'package:mero_din_app/features/taskmanager/data/datasources/task_local_datasource.dart';
import 'package:mero_din_app/features/taskmanager/data/repositories/task_repository_impl.dart';
import 'package:mero_din_app/features/taskmanager/domain/repositories/employee_repository.dart';
import 'package:mero_din_app/features/taskmanager/domain/repositories/task_repository.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/add_task_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/add_taskinfo_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/create_subtask_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/delete_subtask.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/delete_subtask_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/delete_task_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/employee_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/get_kanban_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/get_priorities_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/get_projects_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/get_task_info_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/get_tasks_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/get_timeline_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/subtask_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/update_subtask_usecase(2).dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/update_subtask_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/upload_file_usecase.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/network_info.dart';
import 'core/network/network_info_impl.dart';
import 'core/services/auth_service.dart';

import 'features/auth/data/datasource/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/change_password_usecase.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton<Dio>(
    () => DioProvider.createDio(sl<AuthService>()), // use your interceptor
  );

  // Register SharedPreferences instance
  final prefs = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => prefs);

  // Internet connection checker
  sl.registerLazySingleton<InternetConnectionChecker>(
    () => InternetConnectionChecker.instance,
  );
  sl.registerLazySingleton(() => AuthService(sl()));
  sl.registerLazySingleton<SignalrService>(
    () => SignalrService(sl<AuthService>()),
  );
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // Get token from SharedPreferences here once, then inject it
  // final token = prefs.getString('token') ?? '';

  //auth
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl(), sl(), sl()),
  );
  sl.registerLazySingleton(() => LoginUsecase(sl()));
  sl.registerLazySingleton(() => SignupUsecase(sl()));
  sl.registerLazySingleton(() => ResetPasswordUsecase(sl()));
  sl.registerLazySingleton(() => ForgetPasswordUsecase(sl()));

  sl.registerLazySingleton(() => ChangePasswordUsecase(sl()));

  sl.registerFactory(() => AuthBloc(sl(), sl(), sl(), sl(), sl()));

  

  
  // Remote Data Source
  sl.registerLazySingleton<TaskRemoteDataSource>(
    () => TaskRemoteDataSource(sl(), sl()), // pass dio, etc
  );

  // Repository
  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(
      sl(),
    ), // TaskRepositoryImpl implements TaskRepository
  );

  // Register EmployeeRepository pointing to the same TaskRepositoryImpl
  sl.registerLazySingleton<EmployeeRepository>(
    () => sl<TaskRepository>() as EmployeeRepository,
  );

  // UseCases
  sl.registerLazySingleton(() => AddTaskUseCase(sl()));
  sl.registerLazySingleton(() => GetTasksUseCase(sl()));
  sl.registerLazySingleton(
    () => GetEmployeesUseCase(sl()),
  ); // now EmployeeRepository is registered
  sl.registerFactory(() => GetPrioritiesUseCase(sl()));
  sl.registerFactory(() => GetProjectsUseCase(sl()));
  sl.registerFactory(() => DeleteTaskUseCase(sl()));
  sl.registerFactory(() => GetTimelineUseCase(sl()));
  // sl.registerFactory(() => GetKanbanUseCase(sl()));
  sl.registerFactory(() => GetTaskInfoUseCase(sl()));
  sl.registerFactory(() => UploadFileUseCase(sl()));
  sl.registerFactory(() => CreateTaskInfoUseCase(sl()));
  sl.registerFactory(() => DeleteTaskInfoUseCase(sl()));
  sl.registerFactory(() => UpdateTaskInfoUseCase(sl()));
  sl.registerFactory(() => GetKanbanUseCase(sl()));
  sl.registerFactory(() => GetSubTasksUseCase(sl()));
  sl.registerFactory(() => CreateSubTaskUseCase(sl()));
  sl.registerFactory(() => SaveSubTaskUseCase(sl()));
  sl.registerFactory(() => DeleteSubTaskUseCase(sl()));
  // Bloc
  sl.registerFactory(
    () => TaskmanagerBloc(
      sl(), // AddTaskUseCase
      sl(), // GetTasksUseCase
      sl(), // GetEmployeesUseCase
      sl(), // GetPrioritiesUseCase
      sl(), // GetProjectsUseCase
      sl(), // DeleteTaskUseCase
      sl(), //getTaskInfoUseCase
      sl(), // uploadFileUsecase
      sl(),
      sl(),
      sl(),
      sl(),
      sl(),
      sl(),
      sl(),
      sl(),
      sl(),
      sl(),
      // sl(), // any other usecase
    ),
  );
}
