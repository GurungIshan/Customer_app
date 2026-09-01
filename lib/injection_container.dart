import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:mero_din_app/core/network/dio_provider.dart';
import 'package:mero_din_app/core/services/signalr_service.dart';
import 'package:mero_din_app/features/RemainderInfo/data/datasources/remainder_info_remote_datasource.dart';
import 'package:mero_din_app/features/RemainderInfo/data/repositories/remainder_info_repository_impl.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/repositories/remainder_info_repository.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/usecases/add_remainder_info_usecase.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/usecases/delete_remainder_info_usecase.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/usecases/get_remainder_info_usecase.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/usecases/update_remainder_info_usecase.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_bloc.dart';
import 'package:mero_din_app/features/auth/domain/usecases/forget_password_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:mero_din_app/features/calls/data/datasources/call_log_remote_datasource.dart';
import 'package:mero_din_app/features/calls/data/repositories/call_log_repository_impl.dart';
import 'package:mero_din_app/features/calls/domain/repositories/call_log_repository.dart';
import 'package:mero_din_app/features/calls/domain/usecases/add_call_log_usecase.dart';
import 'package:mero_din_app/features/calls/domain/usecases/delete_call_log_usecase.dart';
import 'package:mero_din_app/features/calls/domain/usecases/get_call_log_usecase.dart';
import 'package:mero_din_app/features/calls/domain/usecases/update_call_log_usecase.dart';
import 'package:mero_din_app/features/calls/presentation/bloc/call_log_bloc.dart';
import 'package:mero_din_app/features/chat/domain/usecases/get_chat_list.dart';
import 'package:mero_din_app/features/chat/domain/usecases/get_group_chat_history.dart';
import 'package:mero_din_app/features/chat/domain/usecases/get_private_chat_history.dart';
import 'package:mero_din_app/features/chat/domain/usecases/send_group_message.dart';
import 'package:mero_din_app/features/chat/domain/usecases/send_private_message.dart';
import 'package:mero_din_app/features/chat/domain/usecases/stream_group_messages.dart';
import 'package:mero_din_app/features/chat/domain/usecases/stream_private_messages.dart';
import 'package:mero_din_app/features/chat/presentation/bloc/all_message_bloc.dart';
import 'package:mero_din_app/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:mero_din_app/features/meeting/domain/repositories/meeting_repository.dart';
import 'package:mero_din_app/features/auth/domain/usecases/signup_usecase.dart';
import 'package:mero_din_app/features/currentTeamInfo/data/datasources/approve_team_remote_datasource.dart';
import 'package:mero_din_app/features/currentTeamInfo/data/datasources/curreent_team_info_remote_datasource.dart';
import 'package:mero_din_app/features/currentTeamInfo/data/datasources/search_user_datasource.dart';
import 'package:mero_din_app/features/currentTeamInfo/data/repositories/approve_repository_impl.dart';
import 'package:mero_din_app/features/currentTeamInfo/data/repositories/current_team_info_repository_impl.dart';
import 'package:mero_din_app/features/currentTeamInfo/data/repositories/search_user_repository_impl.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/repositories/approve_repository.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/repositories/current_team_info_repository.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/repositories/search_user_repository.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/usercases/add_current_team_info_use_case.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/usercases/approve_usecase.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/usercases/current_team_info_use_case.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/usercases/delete_current_team_info_use_case.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/usercases/search_user_usecase.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/usercases/update_current_team_info_use_case.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/bloc/approve_team_bloc.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/current_team/current_team_info_bloc.dart';
import 'package:mero_din_app/features/currentTeamInfo/presentation/bloc/search_user/search_user_bloc.dart';
import 'package:mero_din_app/features/event/data/datasources/event_remote_datasource.dart';
import 'package:mero_din_app/features/event/data/respositories/event_repository_impl.dart';
import 'package:mero_din_app/features/event/domain/repositories/event_repository.dart';
import 'package:mero_din_app/features/event/domain/usecases/add_event_usecase.dart';
import 'package:mero_din_app/features/event/domain/usecases/delete_event_usecase.dart';
import 'package:mero_din_app/features/event/domain/usecases/get_event_usecase.dart';
import 'package:mero_din_app/features/event/domain/usecases/update_event_usecase.dart';
import 'package:mero_din_app/features/event/presentation/bloc/event_bloc.dart';
import 'package:mero_din_app/features/holidays/data/datasources/standard_date_local_datasource.dart';
import 'package:mero_din_app/features/holidays/data/datasources/standard_date_remote_datasource.dart';
import 'package:mero_din_app/features/holidays/data/repositories/standard_date_repository_impl.dart';
import 'package:mero_din_app/features/holidays/domain/repositories/standard_date_repository.dart';
import 'package:mero_din_app/features/holidays/domain/usecases/standard_date_usecase.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_bloc.dart';
import 'package:mero_din_app/features/meeting/data/datasources/meeting_remote_datasource.dart';
import 'package:mero_din_app/features/meeting/data/repositories/meeting_repository_impl.dart';
import 'package:mero_din_app/features/meeting/domain/usecases/add_meeting_usecase.dart';
import 'package:mero_din_app/features/meeting/domain/usecases/delete_meeting_usecase.dart';
import 'package:mero_din_app/features/meeting/domain/usecases/get_meeting_usecase.dart';
import 'package:mero_din_app/features/meeting/domain/usecases/update_meeting_usecase.dart';
import 'package:mero_din_app/features/meeting/presentation/bloc/meeting_bloc.dart';
import 'package:mero_din_app/features/notes/data/datasources/notes_remote_datasource.dart';
import 'package:mero_din_app/features/notes/data/respositories/notes_repository_impl.dart';
import 'package:mero_din_app/features/notes/domain/repositories/notes_repository.dart';
import 'package:mero_din_app/features/notes/domain/usecases/add_notes_usecase.dart';
import 'package:mero_din_app/features/notes/domain/usecases/delete_notes_usecase.dart';
import 'package:mero_din_app/features/notes/domain/usecases/get_notes_usecase.dart';
import 'package:mero_din_app/features/notes/domain/usecases/update_notes_usecase.dart';
import 'package:mero_din_app/features/notes/presentation/bloc/notes_bloc.dart';
import 'package:mero_din_app/features/phoneCallLogs/data/datasources/call_log_datasource.dart';
import 'package:mero_din_app/features/phoneCallLogs/data/repositories/call_log_repository_impl.dart';
import 'package:mero_din_app/features/phoneCallLogs/domain/repositories/call_log_repository.dart';
import 'package:mero_din_app/features/phoneCallLogs/domain/usecases/get_recent_calls_usecase.dart';
import 'package:mero_din_app/features/phoneCallLogs/presentation/bloc/call_log_cubit.dart';
import 'package:mero_din_app/features/profile/data/datasources/user_remote_datasource.dart';
import 'package:mero_din_app/features/profile/data/repositories/user_repositiory_impl.dart';
import 'package:mero_din_app/features/profile/domain/repositories/user_respository.dart';
import 'package:mero_din_app/features/profile/domain/usecases/edit_current_user_usercase.dart';
import 'package:mero_din_app/features/profile/domain/usecases/get_current_user_usercase.dart';
import 'package:mero_din_app/features/profile/presentation/bloc/current_user_bloc.dart';
import 'package:mero_din_app/features/schedule/data/datasources/schedule_remote_datasource.dart';
import 'package:mero_din_app/features/schedule/data/respositories/schedule_repository_impl.dart';
import 'package:mero_din_app/features/schedule/domain/repositories/schedule_repository.dart';
import 'package:mero_din_app/features/schedule/domain/usecases/add_schedule_usecase.dart';
import 'package:mero_din_app/features/schedule/domain/usecases/delete_schedule_usecase.dart';
import 'package:mero_din_app/features/schedule/domain/usecases/get_schedule_usecase.dart';
import 'package:mero_din_app/features/schedule/domain/usecases/update_schedule_usecase.dart';
import 'package:mero_din_app/features/schedule/presentation/bloc/schedule_bloc.dart';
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
import 'package:mero_din_app/features/teamInfo/data/datasources/team_info_remote_datasource.dart';
import 'package:mero_din_app/features/teamInfo/domain/usercases/delete_team_info_use_case.dart';
import 'package:mero_din_app/features/teamInfo/domain/usercases/update_team_info_use_case.dart';
import 'package:mero_din_app/features/teamInfo/domain/usercases/team_info_use_case.dart';
import 'package:mero_din_app/features/teamInfo/presentation/bloc/team_info_bloc.dart';
import 'package:mero_din_app/features/teamMembers/data/datasource/members_remote_datasource.dart';
import 'package:mero_din_app/features/teamMembers/data/repositories/member_repository_impl.dart';
import 'package:mero_din_app/features/teamMembers/domain/repositories/member_repository.dart';
import 'package:mero_din_app/features/teamMembers/domain/usecases/get_members_usecase.dart';
import 'package:mero_din_app/features/teamMembers/presentation/bloc/members_bloc.dart';
import 'package:mero_din_app/features/upload/data/datasources/upload_images_remote_datasource.dart';
import 'package:mero_din_app/features/upload/data/repositories/upload_image_repository_impl.dart';
import 'package:mero_din_app/features/upload/domain/repositories/upload_image_repository.dart';
import 'package:mero_din_app/features/upload/domain/usecases/upload_images_data_use_case.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_bloc.dart';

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

import 'features/teamInfo/data/repositories/team_info_repository_impl.dart';
import 'features/teamInfo/domain/repositories/team_info_repository.dart';
import 'features/teamInfo/domain/usercases/add_team_info_use_case.dart';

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

  //currentUser
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => GetCurrentUserUsercase(sl()));
  sl.registerLazySingleton(() => EditCurrentUserUsercase(sl()));

  sl.registerFactory(() => CurrentUserBloc(sl(), sl()));

  //teamInfo
  sl.registerLazySingleton<TeamInfoRemoteDataSource>(
    () => TeamInfoRemoteDatasourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<TeamInfoRepository>(
    () => TeamInfoRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => TeamInfoUseCase(sl()));
  sl.registerLazySingleton(() => AddTeamInfoUseCase(sl()));
  sl.registerLazySingleton(() => DeleteTeamInfoUseCase(sl()));
  sl.registerLazySingleton(() => UpdatTeamInfoUseCase(sl()));

  sl.registerFactory(() => TeamInfoBloc(sl(), sl(), sl(), sl()));

  //CurrentteamInfo
  sl.registerLazySingleton<CurrentTeamInfoRemoteDatasource>(
    () => CurrentTeamInfoRemoteDatasourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<CurrentTeamInfoRepository>(
    () => CurrentTeamInfoRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => CurrentTeamInfoUseCase(sl()));
  sl.registerLazySingleton(() => AddCurrentTeamInfoUseCase(sl()));
  sl.registerLazySingleton(() => DeleteCurrentTeamInfoUseCase(sl()));
  sl.registerLazySingleton(() => UpdatCurrentTeamInfoUseCase(sl()));

  sl.registerFactory(() => CurrentTeamInfoBloc(sl(), sl(), sl(), sl()));

  //CurrentteamInfo
  sl.registerLazySingleton<SearchUserDatasource>(
    () => SearchUserDatasourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<SearchUserRepository>(
    () => SearchUserRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => SearchUsersUseCase(sl()));

  sl.registerFactory(() => UserSearchBloc(sl()));

  //approveRequest
  sl.registerLazySingleton<ApproveTeamRemoteDatasource>(
    () => ApproveTeamRemotaDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<ApproveRepository>(
    () => ApproveRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => ApproveUsecase(sl()));

  sl.registerFactory(() => ApproveTeamBloc(sl()));

  //schedule
  sl.registerLazySingleton<ScheduleRemoteDataSource>(
    () => ScheduleRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<ScheduleRepository>(
    () => ScheduleRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => GetSchedulesUseCase(sl()));

  sl.registerFactory(() => AddScheduleUseCase(sl()));
  sl.registerFactory(() => DeleteScheduleUsecase(sl()));
  sl.registerFactory(() => UpdateScheduleUsecase(sl()));

  sl.registerFactory(() => ScheduleBloc(sl(), sl(), sl(), sl()));

  //event
  sl.registerLazySingleton<EventRemoteDatasource>(
    () => EventRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<EventRepository>(
    () => EventRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => GetEventUseCase(sl()));

  sl.registerFactory(() => AddEventUseCase(sl()));
  sl.registerFactory(() => DeleteEventUsecase(sl()));
  sl.registerFactory(() => UpdateEventUsecase(sl()));

  sl.registerFactory(() => EventBloc(sl(), sl(), sl(), sl()));

  //meeting
  sl.registerLazySingleton<MeetingRemoteDatasource>(
    () => MeetingRemoteDatasourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<MeetingsRepository>(
    () => MeetingRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => GetMeetingUseCase(sl()));

  sl.registerFactory(() => AddMeetingUseCase(sl()));
  sl.registerFactory(() => DeleteMeetingUsecase(sl()));
  sl.registerFactory(() => UpdateMeetingUsecase(sl()));

  sl.registerFactory(() => MeetingBloc(sl(), sl(), sl(), sl()));

  //call logs
  sl.registerLazySingleton<CallLogRemoteDatasource>(
    () => CallLogRemoteDatasourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<CallLogRepository>(
    () => CallLogRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => GetCallLogUseCase(sl()));

  sl.registerFactory(() => AddCallLogUseCase(sl()));
  sl.registerFactory(() => DeleteCallLogUsecase(sl()));
  sl.registerFactory(() => UpdateCallLogUsecase(sl()));

  sl.registerFactory(() => CallLogBloc(sl(), sl(), sl(), sl()));

  //remainder info
  sl.registerLazySingleton<RemainderInfoRemoteDatasource>(
    () => RemainderInfoRemoteDatasourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<RemainderInfoRepository>(
    () => RemainderInfoRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => GetRemainderInfoUseCase(sl()));

  sl.registerFactory(() => AddRemainderInfoUseCase(sl()));
  sl.registerFactory(() => DeleteRemainderInfoUsecase(sl()));
  sl.registerFactory(() => UpdateRemainderInfoUsecase(sl()));

  sl.registerFactory(() => RemainderInfoBloc(sl(), sl(), sl(), sl()));

  //get members
  sl.registerLazySingleton<MemberRemoteDataSource>(
    () => MemberRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<MemberRepository>(() => MemberRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetMembersUseCase(sl()));

  sl.registerFactory(() => MemberBloc(sl()));

  //standard dates
  sl.registerLazySingleton<StandardDateRemoteDataSource>(
    () => StandardDateRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<StandardDateLocalDatasource>(
    () => StandardDateLocalDatasourceImpl(),
  );
  sl.registerLazySingleton<StandardDateRepository>(
    () => StandardDateRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => GetStandardDatesUseCase(sl()));
  sl.registerLazySingleton(() => GetCachedStandardDatesUseCase(sl()));

  sl.registerFactory(() => StandardDateBloc(sl(), sl()));

  // //for company info
  // sl.registerLazySingleton<CompanyInfoRemoteDataSource>(
  //     () => CompanyInfoRemoteDataSourceImpl(sl(), sl()));
  // sl.registerLazySingleton<CompanyInfoRepository>(
  //     () => CompanyInfoRepositoryImpl(sl(), sl()));
  // sl.registerLazySingleton(() => CompanyInfoUseCase(sl()));
  // sl.registerLazySingleton(() => UpdateCompanyInfoUseCase(sl()));

  // sl.registerFactory(() => CompanyInfoBloc(sl(), sl()));

  //for upload Image
  sl.registerLazySingleton<UploadImageRemoteDataSource>(
    () => UploadImageRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<UploadImageRepository>(
    () => UploadImageRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => UploadImageDataUseCase(sl()));

  sl.registerFactory(() => UploadBloc(sl()));

  //for phonecall logs
  sl.registerLazySingleton<PhoneCallLogDataSource>(
    () => PhoneCallLogDataSource(),
  );

  sl.registerLazySingleton<PhoneCallLogRepository>(
    () => PhoneCallLogRepositoryImpl(sl<PhoneCallLogDataSource>()),
  );

  sl.registerLazySingleton(
    () => GetRecentCallsUseCase(sl<PhoneCallLogRepository>()),
  );

  sl.registerLazySingleton(() => CallLogCubit(sl<GetRecentCallsUseCase>()));

  //Notes
  sl.registerLazySingleton<NotesRemoteDatasource>(
    () => NotesRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<NotesRepository>(
    () => NotesRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton(() => GetNotesUseCase(sl()));

  sl.registerFactory(() => AddNotesUseCase(sl()));
  sl.registerFactory(() => DeleteNotesUsecase(sl()));
  sl.registerFactory(() => UpdateNotesUsecase(sl()));

  sl.registerFactory(() => NotesBloc(sl(), sl(), sl(), sl()));

  // sl.registerLazySingleton<ChatRemoteDataSource>(
  //   () => ChatRemoteDataSourceImpl(sl<SignalrService>(), sl<Dio>()),
  // );

  // sl.registerLazySingleton<ChatRepository>(() => ChatRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetGroupChatHistory(sl()));
  sl.registerLazySingleton(() => GetPrivateChatHistory(sl()));
  sl.registerLazySingleton(() => SendGroupMessage(sl()));
  sl.registerLazySingleton(() => SendPrivateMessage(sl()));
  sl.registerLazySingleton(() => StreamGroupMessages(sl()));
  sl.registerLazySingleton(() => StreamPrivateMessages(sl()));
  sl.registerLazySingleton(() => GetMessageListUseCase(sl()));
  sl.registerFactory(() => ChatBloc(sl(), sl(), sl(), sl(), sl(), sl(), sl()));
  sl.registerFactory(() => AllMessageBloc(sl()));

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
