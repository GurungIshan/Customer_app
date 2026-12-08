class ApiConstants {
  // static const String baseUrl = 'http://10.0.2.2:5054';
  // static const String baseUrl = 'https://merodinapi.soft-acc.com';

  // static const String baseUrl = 'https://env-dashboard-api.upcodenepal.com';

  static const String baseUrl = "https://kmc-clientauth.soft-acc.com";
  static const String envBaseURL = "https://env-dashboard-api.upcodenepal.com";

  // login
  static const String login = "/CustomerToken";
  static String token = "CUSTOMER_TOKEN";
  static String refreshToken = "REFRESH_TOKEN";
  static String adminToken = "ADMIN_TOKEN";
  static String tokenExpire = "TOKEN_EXPIRE";

  static const String cardNo = "";
  static const String mobileNo = "";
  static const String clientID = "ClientID";
  static const String grantType = "";

  static const Map<String, List<int>> clusterWardMap = {
    "C1": [2, 3, 4, 5, 7],
    "C2": [1, 11, 28, 29, 30],
    "C3": [6, 8, 9],
    "C4": [16, 17, 26],
    "C5": [13, 14, 15],
    "C6": [10, 31, 32],
    "C7": [12, 18, 19, 21, 22, 23, 24, 25, 27],
    "waste_test": [123],
    "redis_test": [1234],
  };

  // static const String baseUrl = 'https://10.0.2.2:44319';
  // static const String baseUrl = 'http://202.51.74.36:9175';

  static const String generateToken = '/Users/GenerateToken';
  static const String signUp = '/Users/';
  static const String changePassword = '/Users/ChangePasswordAsync';
  static const String getTablWithOccupyStatus =
      '/api/v1/ResturantTables/GetTablWithOccupyStatus';
  static const String getTodayOrderCount =
      '/api/v1/ItemOrderMaster/GetTodayOrdersCount';
  static const String editCategory = '/api/v1/Category/';
  static const String getAllActiveCategories =
      '/api/v1/Category/GetAllActiveCategory';
  static const String getAllActiveProducts =
      '/api/v1/Product/GetAllActiveProducts';
  static const String getAllUserGroup = '/api/UserGroup';
  static const String changeOrderTable = '/api/v1/ItemOrderMaster/ChangeTable';
  static const String addTable = '/api/v1/ResturantTables';
  static const String getAllUserGroups = '/api/v1/UserGroups/GetAllUserGroups';
  static const String teamInfo = '/api/v1/TeamInfo';
  static const String getTeamInfo = '/api/v1/TeamInfo/GetAll';
  static const String getTeamMapInfo = '/api/v1/UserTeamMapInfo';
  static const String addTeamMembers =
      '/api/v1/UserTeamMapInfo/AddTeamToMember';
  static const String companyInfo = '/api/v1/CompanyInfo';
  static const String editCustomer = '/api/v1/Customer';
  static const String getUserEmail = '/Users/SearchUserViaEmail';
  static const String getCurrentTeamInfo =
      '/api/v1/UserTeamMapInfo/GetCurUserTeams';
  static const String approveRequest =
      '/api/v1/UserTeamMapInfo/ApproveRejectCancelTeamRequest';
  static const String getScheduleByDateRange =
      '/api/v1/ScheduleInfo/GetScheduleInfoByDateRange';
  static const String getEventByDateRange =
      '/api/v1/EventManagementInfo/GetEventManagementInfoByDateRange';
  static const String scheduleInfo = '/api/v1/ScheduleInfo';
  static const String eventInfo = '/api/v1/EventManagementInfo';
  static const String getAllscheduleInfo = '/api/v1/ScheduleInfo/GetAll';
  static const String getMembers = '/api/v1/UserTeamMapInfo/GetMembersForTeam';
  static const String meetingInfo = '/api/v1/MeetingInfo';
  static const String getMeetingByDateRange =
      '/api/v1/MeetingInfo/GetMeetingInfoByDateRange';
  static const String callLogInfo = '/api/v1/CallLogInfo';
  static const String getcallLogByDateRange =
      '/api/v1/CallLogInfo/GetCallLogInfoByDateRange';
  static const String remainderInfo = '/api/v1/RemainderInfo';
  static const String getremainderByDateRange =
      '/api/v1/RemainderInfo/GetRemainderInfoByDateRange';
  static const String notes = '/api/v1/Notes';
  static const String getNotes = '/api/v1/Notes/GetNotesByTeamInfoID';
  static const String resetPassword = '/Users/ResetPassword';
  static const String forgetPassword = '/Users/ForgotPassword';

  static const String taskbaseUrl = 'https://env-dashboard-api.upcodenepal.com';
  static const String getProjects = '/api/Task/List';
  static const String getPriorities = '/api/Task/TaskInfo/GetPriorityList';
  static const String addProject = '/api/Task/Save';
  static const String deleteProject = '/api/Task/Delete';
  static const String fetchEmployees = '/api/GetClusterWiseEmployee';
  static const String getKanban = '/api/Task/TaskInfo/stages-with-tasks';
  static const String getTaskInfo = '/api/Task/TaskInfo/List';
  static const String addTaskInfo = '/api/Task/TaskInfo/Save';
  static const String uploadFile = '/api/UploadFile';
  static const String deleteTaskInfo = '/api/Task/TaskInfo/Delete';
  static const String getSubTask = '/api/Task/SubTask/List';
  static const String addSubTask = '/api/Task/SubTask/Save';

  static const String activitySection = "/api/Activity/ServerSearch";
  static const String saveFeedbackPublic = "/SaveCustomerFeedback";
  static const String filterCustomerFeedback = "/user/FilterCustomerFeedback";
  static const String saveRequestWasteCollectionPublic =
      "/SaveRequestWasteCollection";
  static const String saveRequestWasteCollection =
      "/user/SaveRequestWasteCollection";
  static const String filterWasteRequestCollection =
      "/user/FilterRequestWasteCollection";

  // Customer Dashboard
  static const String customerInfo = '/api/GetLogedInCustomerInfo';
  static const String customerCompanyInfo = '/api/GetCompanyInfo';
  static const String filterNotice = '/FilterNotice';
  static const String saveFeedback = '/user/SaveCustomerFeedback';

  // KMC GPS
  static const String kirtipurGpsBaseUrl = "https://banchareapi.soft-acc.com/api/gps";
  static const String garbageCollection = "/GetCurrentVehicleTrip";
}
