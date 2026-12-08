import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/network/dio_provider.dart';
import 'package:mero_din_app/core/services/location_permission_service.dart';
import 'package:mero_din_app/core/services/signalr_service.dart';
import 'package:mero_din_app/features/auth/data/datasource/customer_auth_local_datasource.dart';
import 'package:mero_din_app/features/auth/data/datasource/customer_auth_remote_datasource.dart';
import 'package:mero_din_app/features/auth/data/repositories/customer_auth_repository_impl.dart';
import 'package:mero_din_app/features/auth/domain/repositories/customer_auth_repository.dart';
import 'package:mero_din_app/features/auth/domain/usecases/clear_customer_session_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/customer_login_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/forget_password_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/save_customer_credentials_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/save_customer_token_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/signup_usecase.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/bloc/customer_auth_bloc.dart';
import 'package:mero_din_app/features/customer/data/datasource/customer_dashboard_remote_datasource.dart';
import 'package:mero_din_app/features/customer/data/datasource/feedback_remote_datasource.dart';
import 'package:mero_din_app/features/customer/data/datasource/gps_location_remote_datasource.dart';
import 'package:mero_din_app/features/customer/data/datasource/vehicle_history_remote_datasource.dart';
import 'package:mero_din_app/features/customer/data/datasource/waste_collection_remote_datasource.dart';
import 'package:mero_din_app/features/customer/data/repositories/customer_dashboard_repository_impl.dart';
import 'package:mero_din_app/features/customer/data/repositories/feedback_repository_impl.dart';
import 'package:mero_din_app/features/customer/data/repositories/gps_location_repository_impl.dart';
import 'package:mero_din_app/features/customer/data/repositories/vehicle_history_repository_impl.dart';
import 'package:mero_din_app/features/customer/data/repositories/waste_collection_repository_impl.dart';
import 'package:mero_din_app/features/customer/domain/repo/customer_dashboard_repository.dart';
import 'package:mero_din_app/features/customer/domain/repo/feedback_repository.dart';
import 'package:mero_din_app/features/customer/domain/repo/gps_location_repository.dart';
import 'package:mero_din_app/features/customer/domain/repo/vehicle_history_repository.dart';
import 'package:mero_din_app/features/customer/domain/repo/waste_collection_repository.dart';
import 'package:mero_din_app/features/customer/domain/usecases/filter_feedback_usecase.dart';
import 'package:mero_din_app/features/customer/domain/usecases/filter_waste_collection_requests.dart';
import 'package:mero_din_app/features/customer/domain/usecases/get_customer_usecase.dart';
import 'package:mero_din_app/features/customer/domain/usecases/kmc_gps/get_gps_location_usecase.dart';
import 'package:mero_din_app/features/customer/domain/usecases/kmc_gps/get_vehicle_history_usecase.dart';
import 'package:mero_din_app/features/customer/domain/usecases/save_feedback_usecase.dart';
import 'package:mero_din_app/features/customer/domain/usecases/save_waste_collection_request.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/customer_dashboard_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/feedback/feedback_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/kmc_gps/gps_location_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/vehicle_history/vehicle_history_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/waste_collection/waste_collection_bloc.dart';
import 'package:mero_din_app/features/feedback/data/datasource/feedback_remote_datasource.dart';
import 'package:mero_din_app/features/feedback/data/datasource/waste_collection_remote_datasource.dart';
import 'package:mero_din_app/features/feedback/data/repositories/feedback_repository_impl.dart';
import 'package:mero_din_app/features/feedback/data/repositories/waste_collection_repository_impl.dart';
import 'package:mero_din_app/features/feedback/domain/repo/feedback_repository.dart';
import 'package:mero_din_app/features/feedback/domain/repo/waste_collection_repository.dart';
import 'package:mero_din_app/features/feedback/domain/usecases/filter_waste_collection_usecase.dart';
import 'package:mero_din_app/features/feedback/domain/usecases/get_customer_feedback_usecase.dart';
import 'package:mero_din_app/features/feedback/domain/usecases/save_public_feedback_usecase.dart';
import 'package:mero_din_app/features/feedback/domain/usecases/save_waste_collection_usecase.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/bloc/feedback_bloc.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/bloc/waste_collection_bloc.dart';
import 'package:mero_din_app/features/welcome_screen/data/datasources/activity_remote_datasource.dart';
import 'package:mero_din_app/features/welcome_screen/data/datasources/clean_kathmandu_remote_datasource.dart';
import 'package:mero_din_app/features/welcome_screen/data/repositories/activity_repository_impl.dart';
import 'package:mero_din_app/features/welcome_screen/data/repositories/clean_kathmandu_repository_impl.dart';
import 'package:mero_din_app/features/welcome_screen/domain/repositories/activity_repo.dart';
import 'package:mero_din_app/features/welcome_screen/domain/repositories/clean_kathmandu_repository.dart';
import 'package:mero_din_app/features/welcome_screen/domain/usecases/get_activities_usecase.dart';
import 'package:mero_din_app/features/welcome_screen/domain/usecases/get_notices_usecase.dart';
import 'package:mero_din_app/features/welcome_screen/domain/usecases/get_running_notice_usecase.dart';
import 'package:mero_din_app/features/welcome_screen/domain/usecases/get_sliders_usecase.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/bloc/bloc/activity_bloc.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/bloc/bloc/clean_kathmandu_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/network/network_info.dart';
import 'core/network/network_info_impl.dart';
import 'core/services/auth_service.dart';
import 'features/auth/data/datasource/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
// import 'features/auth/presentation/bloc/auth_bloc.dart';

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

  // sl.registerLazySingleton(() => ChangePasswordUsecase(sl()));

  // sl.registerFactory(() => AuthBloc(sl(), sl(), sl(), sl()));

  // Data Source
  sl.registerLazySingleton<CleanKathmanduRemoteDataSource>(
    () => CleanKathmanduRemoteDataSourceImpl(client: sl()),
  );
  // Repository
  sl.registerLazySingleton<CleanKathmanduRepository>(
    () => CleanKathmanduRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton(() => GetRunningNoticeUseCase(sl()));
  sl.registerLazySingleton(() => GetSlidersUseCase(sl()));
  sl.registerLazySingleton(() => GetNoticesUseCase(sl()));

  // BLoC
  sl.registerFactory(
    () => CleanKathmanduBloc(
      getSlidersUseCase: sl(),
      getNoticesUseCase: sl(),
      getRunningNoticeUseCase: sl(),
    ),
  );

  // Activity
  sl.registerLazySingleton<ActivityRemoteDataSource>(
    () => ActivityRemoteDataSourceImpl(
      dio: sl<Dio>(),
      activityUrl: '${ApiConstants.envBaseURL}${ApiConstants.activitySection}',
      imageBaseUrl: ApiConstants.baseUrl,
    ),
  );

  sl.registerLazySingleton<ActivityRepository>(
    () => ActivityRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton(() => GetActivitiesUseCase(sl()));

  sl.registerFactory(() => ActivityBloc(getActivitiesUseCase: sl()));

  // Feedback Data Source
  sl.registerLazySingleton<FeedbackPublicRemoteDataSource>(
    () => FeedbackPublicRemoteDataSourceImpl(dio: sl<Dio>()),
  );

  // Feedback Repository
  sl.registerLazySingleton<FeedbackPublicRepository>(
    () => FeedbackRepositoryPublicImpl(remoteDataSource: sl()),
  );

  // Feedback Use Cases
  sl.registerLazySingleton(() => SavePublicFeedbackUseCase(repository: sl()));

  sl.registerLazySingleton(() => GetCustomerFeedbackUseCase(repository: sl()));

  // Feedback Bloc
  sl.registerFactory(
    () => FeedbackPublicBloc(
      savePublicFeedbackUseCase: sl(),
      getCustomerFeedbackUseCase: sl(),
    ),
  );

  // Waste Collection

  sl.registerLazySingleton<WasteCollectionPublicRemoteDataSource>(
    () => WasteCollectionPublicRemoteDataSourceImpl(dio: sl()),
  );

  sl.registerLazySingleton<WasteCollectionPublicRepository>(
    () => WasteCollectionPublicRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton(() => SaveWasteCollectionUseCase(sl()));

  sl.registerLazySingleton(() => FilterWasteCollectionUseCase(sl()));

  sl.registerFactory(
    () => WasteCollectionPublicBloc(
      saveWasteCollection: sl(),
      filterWasteCollection: sl(),
      repository: sl(),
    ),
  );
  sl.registerLazySingleton<CustomerAuthRemoteDataSource>(
    () => CustomerAuthRemoteDataSourceImpl(dio: sl<Dio>()),
  );

  sl.registerLazySingleton<CustomerAuthLocalDataSource>(
    () => CustomerAuthLocalDataSourceImpl(
      sharedPreferences: sl<SharedPreferences>(),
      authService: sl<AuthService>(),
    ),
  );

  sl.registerLazySingleton<CustomerAuthRepository>(
    () => CustomerAuthRepositoryImpl(
      remoteDataSource: sl<CustomerAuthRemoteDataSource>(),
      localDataSource: sl<CustomerAuthLocalDataSource>(),
    ),
  );

  sl.registerLazySingleton(
    () => CustomerLoginUseCase(repository: sl<CustomerAuthRepository>()),
  );

  sl.registerLazySingleton(
    () => SaveCustomerTokenUseCase(repository: sl<CustomerAuthRepository>()),
  );

  sl.registerLazySingleton(
    () => SaveCustomerCredentialsUseCase(
      repository: sl<CustomerAuthRepository>(),
    ),
  );

  sl.registerLazySingleton(
    () => ClearCustomerSessionUseCase(repository: sl<CustomerAuthRepository>()),
  );
  sl.registerFactory(
    () => CustomerAuthBloc(
      loginUseCase: sl<CustomerLoginUseCase>(),
      saveTokenUseCase: sl<SaveCustomerTokenUseCase>(),
      saveCredentialsUseCase: sl<SaveCustomerCredentialsUseCase>(),
      clearSessionUseCase: sl<ClearCustomerSessionUseCase>(),
    ),
  );

  // Customer Dashboard
  sl.registerLazySingleton<CustomerDashboardRemoteDataSource>(
    () => CustomerDashboardRemoteDataSourceImpl(dio: sl<Dio>()),
  );

  sl.registerLazySingleton<CustomerDashboardRepository>(
    () => CustomerDashboardRepositoryImpl(
      remoteDataSource: sl<CustomerDashboardRemoteDataSource>(),
    ),
  );

  sl.registerLazySingleton(
    () => GetCustomerDashboardUseCase(
      repository: sl<CustomerDashboardRepository>(),
    ),
  );

  sl.registerFactory(
    () => CustomerDashboardBloc(
      getDashboardUseCase: sl<GetCustomerDashboardUseCase>(),
    ),
  );

  // Waste Collection

  sl.registerLazySingleton<WasteCollectionRemoteDataSource>(
    () => WasteCollectionRemoteDataSourceImpl(dio: sl()),
  );

  sl.registerLazySingleton<WasteCollectionRepository>(
    () => WasteCollectionRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton(() => SaveWasteCollectionRequest(sl()));

  sl.registerLazySingleton(() => FilterWasteCollectionRequests(sl()));

  sl.registerFactory(
    () => WasteCollectionBloc(
      saveWasteCollectionRequest: sl(),
      filterWasteCollectionRequests: sl(),
    ),
  );

  // Customer Feedback Data Source
  sl.registerLazySingleton<FeedbackRemoteDataSource>(
    () => FeedbackRemoteDataSourceImpl(dio: sl<Dio>()),
  );

  // Customer Feedback Repository
  sl.registerLazySingleton<FeedbackRepository>(
    () => FeedbackRepositoryImpl(
      remoteDataSource: sl<FeedbackRemoteDataSource>(),
    ),
  );

  // Customer Feedback Use Cases
  sl.registerLazySingleton(() => SaveFeedbackUseCase(sl<FeedbackRepository>()));

  sl.registerLazySingleton(
    () => FilterFeedbackUseCase(sl<FeedbackRepository>()),
  );
  sl.registerFactory(
    () => FeedbackBloc(saveFeedbackUseCase: sl(), filterFeedbackUseCase: sl()),
  );


  // ================= GPS LOCATION =================

// Data Source
sl.registerLazySingleton<GpsLocationRemoteDataSource>(
  () => GpsLocationRemoteDataSourceImpl(
    dio: sl(),
  ),
);

// Repository
sl.registerLazySingleton<GpsLocationRepository>(
  () => GpsLocationRepositoryImpl(
    remoteDataSource: sl(),
  ),
);

// Use Case
sl.registerLazySingleton(
  () => GetGpsLocationUseCase(
    repository: sl(),
  ),
);

// BLoC
sl.registerFactory(
  () => GpsLocationBloc(
    getGpsLocationUseCase: sl(),
  ),
);


// ================= VEHICLE HISTORY =================

// Data Source
sl.registerLazySingleton<VehicleHistoryRemoteDataSource>(
  () => VehicleHistoryRemoteDataSourceImpl(
    dio: sl(),
  ),
);

// Repository
sl.registerLazySingleton<VehicleHistoryRepository>(
  () => VehicleHistoryRepositoryImpl(
    remoteDataSource: sl(),
  ),
);

// Use Case
sl.registerLazySingleton(
  () => GetVehicleHistoryUseCase(
    repository: sl(),
  ),
);

// BLoC
sl.registerFactory(
  () => VehicleHistoryBloc(
    getVehicleHistoryUseCase: sl(),
  ),
);


// ================= LOCATION SERVICE =================

sl.registerLazySingleton(
  () => LocationPermissionService(),
);
}
